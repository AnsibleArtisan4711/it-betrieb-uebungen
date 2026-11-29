#!/usr/bin/env bash
# Gemeinsame Hilfen der Übungsreihe Jira Service Management (Linux-Modelle). Nur im Testlabor ausführen.
# Alle Dateien liegen unter /tmp/jsm33 und werden am Ende gelöscht.
# Hinweis: Es läuft KEIN Jira, KEIN Confluence und KEIN Jira Service Management. Die Skripte rechnen mit Python 3 und SQLite an erfundenen Tickets;
# Aussagen zu JSM, JQL, Automation und Atlassian-APIs stehen nur in den Aufgaben als Fachwissen und sind nicht ausgeführt.
W=/tmp/jsm33
step() { echo; echo "## $*"; }
cmd() { echo "\$ $*"; "$@" 2>&1; return $?; }
run() { echo "\$ $1"; bash -c "$1" 2>&1; return $?; }
lab_down() { rm -rf "$W"; }
lab_up() { lab_down >/dev/null 2>&1; mkdir -p "$W"; chmod 777 "$W"; cd "$W" || exit 1; }
trap 'lab_down >/dev/null 2>&1' EXIT
