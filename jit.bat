


::cd "D:\PC-RODRIGO\TESTES\Nova pasta"
::"D:\PC-RODRIGO\RODRIGO\7 - GITHUB\PortableGit\git-cmd.exe" init

@echo off
setlocal enabledelayedexpansion

set PROJETO=%~dp0

::---------------------------------------------------------------
goto _main

:msg_not_found_git
cls
echo ====================================
echo Directory Not Found [ %PROJETO%.git ] 
echo Starting Git....
echo ====================================
pause
cls
exit /b

::---------------------------------------------------------------
:msg_not_found_file_git-cmd.exe
cls
echo ====================================
echo File Not Found [!GIT_PATH!\git-cmd.exe] 
echo Git Will Be Closed
echo ====================================
pause
cls
exit /b
::---------------------------------------------------------------
:msg_not_found_bin_git.exe
cls
echo ====================================
echo File Not Found [!GIT_PATH!\bin\git.exe]  
echo Git Will Be Closed
echo ====================================
pause
cls
exit /b
::---------------------------------------------------------------
:msg_not_founds_files
cls
echo ====================================
echo Files Not Found, Reinstall Github Portable 
echo Git Will Be Closed
echo ====================================
pause
cls
exit /b
::---------------------------------------------------------------

:found_files
set files[0]=cmd\git.exe
set files[1]=bin\bash.exe
set files[2]=bin\sh.exe 

set i=0
:loop
if defined files[%i%] (
    
   if not exist !GIT_PATH!\!files[%i%]! (
    call :msg_not_founds_files
    goto fim )

    set /a i+=1
    goto loop
)

exit /b

::---------------------------------------------------------------

:config_user
mkdir .git
set /p USER_NAME= Username: 
set /p USER_EMAIL= Email: 
set /p REMOTE= Remote: 
exit /b
::---------------------------------------------------------------

:generate_key
set /p KEY=Generate Key[S/N]:
 if /I "%KEY%"=="S" (
     echo Gerando chave...
     ssh-keygen -t ed25519 -C !USER_EMAIL! -f %USERPROFILE%\.ssh\id_ed25519 -N "" -q
     echo ==========================================
     echo Add Public Key On Github
     type %USERPROFILE%\.ssh\id_ed25519.pub
     echo ==========================================
) else (
        echo Cancelado
        )
exit /b
::---------------------------------------------------------------
:_main

if not exist .git (
    
    call :msg_not_found_git 
    set /p GIT_PATH= Portable Git Directory: 
    
    call :found_files            

    if not exist !GIT_PATH!\bin\git.exe  ( 
        call :msg_not_found_bin_git.exe
        goto fim
    ) else (
            set GIT=!GIT_PATH!\bin\git.exe 
            call :config_user
            call :generate_key
            cmd /c "!GIT!" init -b main && "!GIT!" config user.name !USER_NAME! && "!GIT!" config user.email !USER_EMAIL! && "!GIT!" remote add origin !REMOTE!
           ) 

    if not exist !GIT_PATH!\git-cmd.exe ( 
        call :msg_not_found_file_git-cmd.exe
        goto fim
    ) else (
            set GIT_CMD=!GIT_PATH!\git-cmd.exe 
            echo =====================================================
            echo.
            echo.
            echo Git is running; to terminate, type exit.
            echo.
            echo.
            echo =====================================================
            call "!GIT_CMD!"
           ) 

     goto :finalizar

) else (
         set /p GIT_PATH= Portable Git Directory:  
         set GIT_CMD=!GIT_PATH!\git-cmd.exe 
         echo =====================================================
         echo.
         echo.
         echo Git is running; to terminate, type exit.
         echo.
         echo.
         echo =====================================================
         call "!GIT_CMD!"  
         
        )



:fim
cls
echo ====================================
echo Git Has Been Terminated
echo ====================================
pause
cls
exit

:finalizar
echo ====================================
echo Git Finished
echo ====================================
pause
exit /b
::" D:\PC-RODRIGO\RODRIGO\7 - GITHUB\PortableGit \git-cmd.exe"

::D:\PC-RODRIGO\TESTES\Nova pasta>"D:\PC-RODRIGO\RODRIGO\7 - GITHUB\PortableGit\git-cmd.exe" c/  init