@echo off
rem Double-click to start the Amazon invoices app on this PC and open it in the browser.
cd /d "%~dp0"
call .venv\Scripts\activate.bat
start "" http://127.0.0.1:8000
echo Amazon invoices app is running. Close this window to stop it.
uvicorn app.main:app
