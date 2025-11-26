@echo off
chcp 65001 >nul
title Smart GIF Converter
echo ===============================
echo   Smart GIF Converter
echo   Balanced Size & Quality
echo ===============================
echo.

if not exist "GIF_Output" mkdir "GIF_Output"

setlocal enabledelayedexpansion
set count=0

for %%i in (*.mp4 *.avi *.mov *.mkv *.webm) do (
    set /a count+=1
    echo [!count!] Converting: %%i
    
    ffmpeg -i "%%i" -vf "fps=12,scale=640:-1:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=128[p];[s1][p]paletteuse=dither=none" -loop 0 "GIF_Output\%%~ni.gif" -y
    
    echo ✓ Done: %%~ni.gif
    echo.
)

echo ===============================
echo FINISHED! Converted !count! videos
echo ===============================
pause