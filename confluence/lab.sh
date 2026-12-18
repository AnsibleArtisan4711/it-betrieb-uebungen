#!/usr/bin/env bash
# Gemeinsame Hilfen der Übungsreihe Confluence (Linux-Modelle). Nur im Testlabor ausführen.
# Alle Dateien liegen unter /tmp/cf41 und werden am Ende gelöscht.
# Hinweis: Es läuft KEIN Confluence und KEIN Jira. Die Skripte rechnen mit Python 3 und SQLite an einem erfundenen Wiki;
# Aussagen zu Confluence, CQL, Makros und Atlassian-APIs stehen nur in den Aufgaben als Fachwissen und sind nicht ausgeführt.
W=/tmp/cf41
step() { echo; echo "## $*"; }
cmd() { echo "\$ $*"; "$@" 2>&1; return $?; }
run() { echo "\$ $1"; bash -c "$1" 2>&1; return $?; }
lab_down() { rm -rf "$W"; }
lab_up() { lab_down >/dev/null 2>&1; mkdir -p "$W"; chmod 777 "$W"; cd "$W" || exit 1; }
trap 'lab_down >/dev/null 2>&1' EXIT
