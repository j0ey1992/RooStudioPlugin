@echo off
rem Adds Traitsmith to Codex and Claude Code on this computer, whichever is there.
cd /d "%~dp0"
set FOUND=
set BAD=
if not exist "plugins\traitsmith\skills\collection\engine\traitsmith.mjs" (echo Unzip the whole folder first, then run this again from the unzipped folder.& pause & exit /b 1)
where node >nul 2>nul || (echo Traitsmith needs Node.js. Get it from https://nodejs.org and run this again.& pause & exit /b 1)
node -e "process.exit(parseInt(process.versions.node)<20?1:0)" || (echo Your Node.js is too old. Get version 20 or newer from https://nodejs.org and run this again.& pause & exit /b 1)
where codex >nul 2>nul && call :codex
where claude >nul 2>nul && call :claude
if not defined FOUND (echo We did not find Codex or Claude Code. Install one of them first and run this again.& pause & exit /b 1)
echo.
if defined BAD (echo Installing in%BAD% did not work. Update it and run this again.& pause & exit /b 1)
echo Traitsmith is installed. Keep the folder "%CD%".
echo Go back to the page and open Codex or Claude Code from there, or start it yourself and paste your sentence.
pause
exit /b 0

:codex
set FOUND=1
rem an older copy may still point somewhere else
call codex plugin marketplace remove loadednft >nul 2>nul
call codex plugin marketplace add "%CD%"
call codex plugin add traitsmith@loadednft || set BAD=%BAD% Codex
exit /b 0

:claude
set FOUND=1
call claude plugin marketplace remove loadednft >nul 2>nul
call claude plugin marketplace add "%CD%"
call claude plugin install traitsmith@loadednft || set BAD=%BAD% Claude Code
exit /b 0
