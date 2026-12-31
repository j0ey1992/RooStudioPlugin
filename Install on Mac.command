#!/bin/sh
# Adds Traitsmith to Codex and Claude Code on this computer, whichever is there.
cd "$(dirname "$0")" || exit 1
PATH="$PATH:/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin"
stop() { echo "$1"; exit 1; }
[ -f plugins/traitsmith/skills/collection/engine/traitsmith.mjs ] || stop "Unzip the whole folder first, then run this again from the unzipped folder."
command -v node >/dev/null || stop "Traitsmith needs Node.js. Get it from https://nodejs.org and run this again."
node -e "process.exit(parseInt(process.versions.node)<20?1:0)" || stop "Your Node.js is too old. Get version 20 or newer from https://nodejs.org and run this again."
found= bad=
if command -v codex >/dev/null; then found=1; codex plugin marketplace remove loadednft >/dev/null 2>&1; codex plugin marketplace add "$PWD"; codex plugin add traitsmith@loadednft || bad="$bad Codex"; fi
if command -v claude >/dev/null; then found=1; claude plugin marketplace remove loadednft >/dev/null 2>&1; claude plugin marketplace add "$PWD"; claude plugin install traitsmith@loadednft || bad="$bad Claude Code"; fi
[ -n "$found" ] || stop "We did not find Codex or Claude Code. Install one of them first and run this again."
echo
[ -z "$bad" ] || stop "Installing in$bad did not work. Update it and run this again."
echo "Traitsmith is installed. Keep the folder $PWD."
echo "Go back to the page and open Codex or Claude Code from there, or start it yourself and paste your sentence."
