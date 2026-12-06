@echo off
REM Registry script to associate .md files with Markdown Viewer HTA
REM Run this script as Administrator

set "HTA_PATH=%~dp0markdown-viewer.hta"

echo Registering Markdown Viewer for .md files...
echo HTA Path: %HTA_PATH%
echo.

REM Create ProgID
reg add "HKEY_CLASSES_ROOT\MarkdownViewer.Document" /ve /d "Markdown Document" /f
reg add "HKEY_CLASSES_ROOT\MarkdownViewer.Document\DefaultIcon" /ve /d "shell32.dll,70" /f
reg add "HKEY_CLASSES_ROOT\MarkdownViewer.Document\shell\open\command" /ve /d "mshta.exe \"%HTA_PATH%\" \"%%1\"" /f

REM Associate .md extension
reg add "HKEY_CLASSES_ROOT\.md" /ve /d "MarkdownViewer.Document" /f
reg add "HKEY_CLASSES_ROOT\.md\OpenWithProgids" /v "MarkdownViewer.Document" /t REG_SZ /d "" /f

REM Associate .markdown extension
reg add "HKEY_CLASSES_ROOT\.markdown" /ve /d "MarkdownViewer.Document" /f
reg add "HKEY_CLASSES_ROOT\.markdown\OpenWithProgids" /v "MarkdownViewer.Document" /t REG_SZ /d "" /f

echo.
echo Registration complete!
echo Now .md and .markdown files will open with Markdown Viewer by default.
echo.
pause
