@echo off
title Joy Command Terminal
color 0A
cls
setlocal enabledelayedexpansion

REM -----------------------------
REM Typing animation function
REM -----------------------------
:type
REM %1 = text to type
set "text=%~1"
for /L %%i in (0,1,1000) do (
    set "char=!text:~%%i,1!"
    if "!char!"=="" goto :typeEnd
    <nul set /p "=!char!"
    ping localhost -n 2 >nul >nul
)
:typeEnd
echo.
exit /b

REM -----------------------------
REM Loading screen
REM -----------------------------
cls
echo =========================================================
call :type "Welcome to the Joy Terminal!"
call :type "Initializing Joy engine..."
call :type "Loading modules..."
call :type "Loading fake Python packages..."
call :type "Setup complete!"
echo =========================================================
echo.

REM -----------------------------
REM Main command loop
REM -----------------------------
:loop
set /p "USERCMD=Joy> "

REM Handle empty input
if "!USERCMD!"=="" goto loop

REM -----------------------------
REM Exit
REM -----------------------------
if /i "!USERCMD!"=="exit" goto end

REM -----------------------------
REM Help
REM -----------------------------
if /i "!USERCMD!"=="help" (
    call :type "Available Joy commands:"
    call :type "py import py modules"
    call :type "py import py packages"
    call :type "py joy"
    call :type "py joyful"
    call :type "py full"
    call :type "joy.py"
    call :type "join modules"
    call :type "install python packages"
    call :type "lango do <file>"
    call :type "Piece do <command>"
    call :type "Piece run <file>"
    call :type "Super run <file>"
    call :type "ghost <file>"
    call :type "Power packages"
    call :type "title terminal import"
    call :type "exit"
    goto loop
)

REM -----------------------------
REM PY Commands
REM -----------------------------
if /i "!USERCMD!"=="py import py modules" (
    call :type "Importing fake Python modules..."
    call :type "Imported fake_module_1, fake_module_2, fake_module_3"
    goto loop
)

if /i "!USERCMD!"=="py import py packages" (
    call :type "Importing fake Python packages..."
    call :type "Installed fake requests, fake numpy, fake pandas"
    goto loop
)

if /i "!USERCMD!"=="py joy" (
    call :type "print(""🤣 This is a funny Joy script!"")"
    goto loop
)

if /i "!USERCMD!"=="py joyful" (
    call :type "https://i.imgflip.com/7y9m0y.jpg"
    call :type "https://i.imgflip.com/8a1u5n.jpg"
    call :type "https://i.imgflip.com/8c0c9v.jpg"
    call :type "Funny meme: When Python works without Python installed!"
    goto loop
)

if /i "!USERCMD!"=="py full" (
    for %%f in (*.py) do (
        copy "%%f" "%%~nf.joy" >nul
        call :type "Converted %%f → %%~nf.joy"
    )
    goto loop
)

if /i "!USERCMD!"=="joy.py" (
    for %%f in (*.py) do (
        copy "%%f" "%%~nf.joy" >nul
        call :type "Copied %%f → %%~nf.joy"
    )
    goto loop
)

if /i "!USERCMD!"=="join modules" (
    copy /b *.py joined_modules.joy >nul
    call :type "All .py files joined into joined_modules.joy"
    goto loop
)

if /i "!USERCMD!"=="install python packages" (
    set /p "USERNAME=Enter your fake Python store username: "
    call :type "Welcome !USERNAME!! Installing fake massive packages..."
    timeout /t 1 >nul
    call :type "Fake TensorFlow installed!"
    call :type "Fake PyTorch installed!"
    call :type "Fake OpenCV installed!"
    call :type "All fake packages installed successfully."
    goto loop
)

REM -----------------------------
REM LANGO Commands
REM -----------------------------
if /i "!USERCMD:~0,9!"=="lango do " (
    set "FILE=!USERCMD:~9!"
    if exist "!FILE!" (
        call :type "Lango processing !FILE!"
        type "!FILE!"
    ) else (
        call :type "Lango file !FILE! not found"
    )
    goto loop
)

REM -----------------------------
REM PIECE Commands
REM -----------------------------
if /i "!USERCMD:~0,9!"=="Piece do " (
    set "CMD=!USERCMD:~9!"
    call :type "Executing Piece command: !CMD!"
    goto loop
)

if /i "!USERCMD:~0,10!"=="Piece run " (
    set "FILE=!USERCMD:~10!"
    if exist "!FILE!" (
        call :type "Running Piece file !FILE!"
        type "!FILE!"
    ) else (
        call :type "Piece file !FILE! not found"
    )
    goto loop
)

REM -----------------------------
REM SUPER Commands
REM -----------------------------
if /i "!USERCMD:~0,10!"=="Super run " (
    set "FILE=!USERCMD:~10!"
    if exist "!FILE!" (
        call :type "Running SUPER file !FILE!"
        type "!FILE!"
    ) else (
        call :type "SUPER file !FILE! not found"
    )
    goto loop
)

if /i "!USERCMD!"=="ghost" (
    call :type "Ghost scan activated!"
    goto loop
)

if /i "!USERCMD!"=="Power packages" (
    call :type "Checking missing files..."
    timeout /t 1 >nul
    call :type "Creating default config files..."
    echo default settings > power_config.txt
    call :type "Power packages are now ready!"
    goto loop
)

if /i "!USERCMD!"=="title terminal import" (
    mkdir commands >nul 2>&1
    echo @echo off > custom_terminal.bat
    echo echo Custom Terminal Ready! >> custom_terminal.bat
    call :type "Created custom_terminal.bat and commands folder."
    goto loop
)

REM -----------------------------
REM Unknown command
REM -----------------------------
call :type "Unknown command: !USERCMD!"
goto loop

:end
call :type "Exiting Joy Terminal..."
pause
