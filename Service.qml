// Mosaïque Daily — service Omarchy : un nouveau fond d'écran chaque jour.
//
// Toutes les 5 minutes (et à l'ouverture de session), le service regarde si
// l'image du jour existe ; sinon il lance bin/mosaique-daily, qui la rend et
// l'applique. Interroger souvent plutôt qu'armer un minuteur de 24 h : un
// minuteur s'arrête pendant la veille, la date, elle, avance.
//
// IPC :
//   omarchy-shell mosaique-daily status
//   omarchy-shell mosaique-daily run        # l'image du jour, si elle manque
//   omarchy-shell mosaique-daily again      # une autre variation aujourd'hui
//   omarchy-shell mosaique-daily pause      # suspend la rotation quotidienne
//   omarchy-shell mosaique-daily resume

import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons

Item {
  id: root

  // Injectés par omarchy-shell.
  property var shell: null
  property var manifest: null

  readonly property string pluginId: manifest ? manifest.id : "mosaique-daily"
  readonly property string sourceDir: manifest ? manifest.__sourceDir : ""
  readonly property string stateDir: (Quickshell.env("XDG_STATE_HOME") || (Quickshell.env("HOME") + "/.local/state")) + "/mosaique-daily"

  property string lastDate: ""
  property string lastFile: ""
  property string lastDesc: ""
  property bool paused: false
  property string lastError: ""

  function today() {
    var d = new Date()
    var p = function(n) { return (n < 10 ? "0" : "") + n }
    return d.getFullYear() + "-" + p(d.getMonth() + 1) + "-" + p(d.getDate())
  }

  function maybeRun() {
    if (!paused && sourceDir && !renderer.running && lastDate !== today()) start([])
  }

  function start(extra) {
    if (renderer.running) return "busy"
    if (!sourceDir) return "plugin folder unknown"
    // argv, jamais une chaîne interprétée par un shell
    renderer.command = ["python3", sourceDir + "/bin/mosaique-daily"].concat(extra)
    renderer.running = true
    return "started"
  }

  function setPaused(value) {
    paused = value
    if (shell) shell.updateEntryInline(pluginId, { paused: value })
    return value ? "paused" : "resumed"
  }

  // État écrit par bin/mosaique-daily (hors du dossier du plugin, que le shell surveille).
  FileView {
    id: stateFile
    path: root.stateDir + "/state.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: {
      try {
        var s = JSON.parse(text())
        root.lastDate = s.date || ""
        root.lastFile = s.file || ""
        root.lastDesc = s.desc || ""
      } catch (e) {}
    }
  }

  // Réglage persistant : l'entrée du plugin dans ~/.config/omarchy/shell.json.
  FileView {
    id: config
    path: Quickshell.env("HOME") + "/.config/omarchy/shell.json"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: {
      try {
        var plugins = JSON.parse(text()).plugins || []
        for (var i = 0; i < plugins.length; i++)
          if (plugins[i] && plugins[i].id === root.pluginId) root.paused = plugins[i].paused === true
      } catch (e) {}
    }
  }

  Process {
    id: renderer
    stderr: StdioCollector { id: errors; waitForEnd: true }
    onExited: function(exitCode) {
      root.lastError = exitCode === 0 ? "" : String(errors.text).trim().split("\n").pop()
      if (exitCode !== 0) console.warn("mosaique-daily: render failed (" + exitCode + "): " + root.lastError)
      stateFile.reload()
    }
  }

  Timer {
    interval: 5 * 60 * 1000
    repeat: true
    running: true
    triggeredOnStart: true
    onTriggered: root.maybeRun()
  }

  ShellIpc {
    target: "mosaique-daily"

    function status(): string {
      return JSON.stringify({ today: root.today(), lastDate: root.lastDate, file: root.lastFile,
        description: root.lastDesc, paused: root.paused, running: renderer.running, error: root.lastError })
    }
    function run(): string { return root.start([]) }
    function again(): string { return root.start(["--again"]) }
    function pause(): string { return root.setPaused(true) }
    function resume(): string { var r = root.setPaused(false); root.maybeRun(); return r }
  }
}
