@echo off
mkdir build 2>nul
for %%f in (bin\*.dart) do (
  dart compile exe "%%f" -o "build\%%~nf.exe"
)
