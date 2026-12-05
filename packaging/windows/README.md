# Сборка для Windows

## Требования

- Python 3 с `tkinter`;
- PyInstaller: `pip install pyinstaller`;
- Inno Setup 6 (`ISCC.exe`; по умолчанию ищется в
  `C:\Program Files (x86)\Inno Setup 6\`, иначе — в `PATH`).

## Сборка

Из корня репозитория:

```bat
pyinstaller --noconfirm --clean --distpath "%CD%\dist" --workpath "%CD%\build" packaging\windows\Calculator.spec
iscc packaging\windows\installer.iss
```

Важно запускать `pyinstaller` из корня репозитория: по умолчанию он кладёт
результат в `dist\` относительно текущего каталога.

## Результат

```
dist\Calculator\Calculator.exe        — приложение (onedir)
dist\installer\Calculator_Setup.exe   — установщик
```
