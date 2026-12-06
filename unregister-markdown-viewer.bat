@echo off
REM Unregister Markdown Viewer from .md file association
REM Run this script as Administrator

echo Removing Markdown Viewer registration...

reg delete "HKEY_CLASSES_ROOT\MarkdownViewer.Document" /f 2>nul
reg delete "HKEY_CLASSES_ROOT\.md" /f 2>nul
reg delete "HKEY_CLASSES_ROOT\.markdown" /f 2>nul

echo.
echo Unregistration complete!
echo.
pause
