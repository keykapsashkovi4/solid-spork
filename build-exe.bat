@echo off
rem Собирает norka-server.exe из norka.js. Нужен Node.js 22+ на Windows.
cd /d "%~dp0"
node -e "require('fs').writeFileSync('sea-config.json',JSON.stringify({main:'norka.js',output:'sea-prep.blob',disableExperimentalSEAWarning:true}))" || exit /b 1
node --experimental-sea-config sea-config.json || exit /b 1
node -e "require('fs').copyFileSync(process.execPath,'norka-server.exe')" || exit /b 1
call npx --yes postject norka-server.exe NODE_SEA_BLOB sea-prep.blob --sentinel-fuse NODE_SEA_FUSE_fce680ab2cc467b6e072b8b5df1996b2 || exit /b 1
del sea-config.json sea-prep.blob
echo Готово: norka-server.exe
pause
