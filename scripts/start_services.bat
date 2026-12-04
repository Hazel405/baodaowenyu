@echo off
cd /d "%~dp0.."
rem --- use the ASCII-path python with project deps preinstalled (fastapi/psycopg2/uvicorn) ---
set PY=C:\bdaopy\python.exe
if not exist "%PY%" (
  echo [ERR] Missing %PY% -- please install fastapi/psycopg2 into a python and set PY here.
  pause >nul
  exit /b 1
)
echo [i] using python: %PY%
netstat -ano | findstr ":8090 " >nul || start "baodao-tiles" /min "%PY%" server\serve_tiles.py
netstat -ano | findstr ":8600 " >nul || start "baodao-rag" /min "%PY%" server\rag_server.py
ping -n 7 127.0.0.1 >nul
curl -s --noproxy "*" -m 3 http://127.0.0.1:8090/street/7/106/55.png -o nul && echo [OK] tiles :8090
curl -s --noproxy "*" -m 8 http://127.0.0.1:8600/api/health && echo  [OK] rag :8600
echo.
echo [i] If "[OK] rag :8600" is MISSING, RAG failed to start.
echo [i] Check: PostgreSQL :5433 running AND Ollama qwen3:8b pulled (ollama list).
echo [i] Services run in minimized windows (baodao-tiles / baodao-rag). Close THIS window only.
pause >nul
