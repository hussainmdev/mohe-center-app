@echo off
cd /d "%~dp0"
if not exist .env (
  echo Missing .env file. Copy .env.example to .env and add your values.
  exit /b 1
)
call flutter build windows --release --dart-define-from-file=.env %*
