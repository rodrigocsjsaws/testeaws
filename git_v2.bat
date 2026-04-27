@echo off


setlocal enabledelayedexpansion

::=============================================================
@REM set "DIRETORIO_GIT_INSTALADO=C:\Program Files\ASUS"
@REM set "DIRETORIO_GIT_INSTALADO_X86=C:\Program Files (x86)\ASUS"
set  "DIRETORIO_GIT_INSTALADO=C:\Program Files\Git" 
set  "DIRETORIO_GIT_INSTALADO_X86=C:\Program Files (x86)\Git" 

set "DIRETORIO_GIT="
set "PROJETO_PATH=%~dp0"
set "FILE_PATH=!PROJETO_PATH!.git\path_git"
::=============================================================

goto :_Main

::=============================================================

:msg_git_nao_instalado
cls
echo ***************************************************************
echo *                                                             *
echo *                   Git NAO Instalado                         *
echo *                                                             *
echo *                Adicionar Pasta Manualmente                  *
echo *                                                             *
echo *      Ex. C:\Program Files\Git    Ex. ~\PortableGit          *
echo *                                                             *
echo ***************************************************************
echo.
exit /b

::=============================================================

:msg_git_nao_encontrado
cls
echo ***************************************************************
echo *                                                             *
echo *                   git.exe NAO Encontrado                    *
echo *                                                             *
echo *                      Reinstalar o Git                       *
echo *                                                             *
echo ***************************************************************
exit /b

::=============================================================

:MSG_ADD_USER_NAME
cls
echo ***************************************************************
echo *                                                             *
echo *                                                             *
echo *           Enter With  Username Or 'x' For Exit              *
echo *                                                             *
echo *                                                             *
echo *************************************************************** 
echo.
exit /b

::=============================================================

:MSG_ADD_USER_EMAIL
cls
echo ***************************************************************
echo *                                                             *
echo *                                                             *
echo *            Enter With  Email Or 'x' For Exit                *
echo *                                                             *
echo *                                                             * 
echo ***************************************************************
echo.
exit /b

::=============================================================
:MSG_ADD_REMOTE
cls
echo ***************************************************************
echo *                                                             * 
echo *                                                             * 
echo *        Enter With Address Remote Or 'x'  For Exit           * 
echo *                                                             * 
echo *                                                             * 
echo ***************************************************************
echo.
exit /b

::=============================================================
:MSG_ADD_USER_DADOS
cls
echo Confirm Your Details And Continue With The Git Installation.
echo.
echo User Name:    !USER_NAME!
echo User Email:   !USER_EMAIL!
echo Remote:       !REMOTE!
echo Project Path: !PROJETO_PATH!
echo Public Key:
type %USERPROFILE%\.ssh\id_ed25519.pub 
echo.

exit /b
::=============================================================


:ADD_USER_NAME
call :MSG_ADD_USER_NAME

set /p USER_NAME= Username:
set "ERRO_NAME=0"

if /I "!USER_NAME!"=="x" (
   goto :final
) 

if  "!USER_NAME: =!"==""  (
 set "ERRO_NAME=1"
 ) 

if  "!USER_NAME!"==""  (
  set "ERRO_NAME=1"
 )


if !ERRO_NAME!  EQU 1 (
    goto :ADD_USER_NAME
)

exit /b

::=============================================================

:ADD_USER_EMAIL
call :MSG_ADD_USER_EMAIL

set /p USER_EMAIL=Email:
set "ERRO_EMAIL=0"

if /I "!USER_EMAIL!"=="x" (
   goto :final
) 

if  "!USER_EMAIL: =!"==""  (
 set "ERRO_EMAIL=1"
 ) 

if  "!USER_EMAIL!"==""  (
  set "ERRO_EMAIL=1"
 )


if !ERRO_EMAIL!  EQU 1 (
    goto :ADD_USER_EMAIL
)

exit /b


::=============================================================
:ADD_REMOTE
call :MSG_ADD_REMOTE

set /p REMOTE=Remote ssh:
set "ERRO_REMOTE=0"

if /I "!REMOTE!"=="x" (
   goto :final
) 

if  "!REMOTE: =!"==""  (
 set "ERRO_REMOTE=1"
 goto :ERRO_REMOTE_ADDRESS
 ) 

if  "!REMOTE!"==""  (
  set "ERRO_REMOTE=1"
    goto :ERRO_REMOTE_ADDRESS
 )

@REM set URL=git@github.com:rodrigocsjs/teste.git
for /f "delims=:" %%A in ("!REMOTE!") do set RESULT_REMOTE=%%A

for /f "delims=" %%i in ('ssh -T !RESULT_REMOTE! 2^>^&1') do (
    set resposta=%%i
    echo !resposta! | find "successfully authenticated" 
    if !errorlevel! == 0 (
        set OK=1
    ) else  (
            set OK=0
         )
)


if !OK!  == 0 (
   echo NAO conectou no git
   if  exist %USERPROFILE%\.ssh\config (
       del %USERPROFILE%\.ssh\config
   )
   
   call :generate_key
)
pause

:ERRO_REMOTE_ADDRESS
if !ERRO_REMOTE!  EQU 1 (
    goto :ADD_REMOTE
)

exit /b

::=============================================================

:config_user
call :ADD_USER_NAME
call :ADD_USER_EMAIL 
call :ADD_REMOTE
call :MSG_ADD_USER_DADOS

set /p OP=Confirm [S/N]:
if /I "!OP!"=="N" (
   goto :final 
) else (
    cls
)
exit /b

::=============================================================

:verificar_git_instalado
if not exist !DIRETORIO_GIT_INSTALADO! (
    if not exist !DIRETORIO_GIT_INSTALADO_X86! (
        if exist !FILE_PATH!  (

            set /p  DIRETORIO_GIT=<!FILE_PATH!   

        ) else (
                    call :msg_git_nao_instalado
                    set /p DIRETORIO_GIT=Entre com Diretorio do Git:
                )
    ) else (
             set "DIRETORIO_GIT=!DIRETORIO_GIT_INSTALADO_X86!"
           )         
) else (  
         set "DIRETORIO_GIT=!DIRETORIO_GIT_INSTALADO!"
       ) 

if not exist "!DIRETORIO_GIT!\cmd\git.exe" ( 
    call :msg_git_nao_encontrado
    goto :fim_busca_git 
    ) else (
            echo \cmd\git.exe Econtrado
            ) 

if not exist "!DIRETORIO_GIT!\bin\git.exe" ( 
    call :msg_git_nao_encontrado
    goto :fim_busca_git 
    ) else (
            echo \bin\git.exe Econtrado
            set GIT="!DIRETORIO_GIT!\bin\git.exe"
            )

exit /b 1

:fim_busca_git  
pause 
exit /b 0

::============================================================= 

:generate_key
set /p KEY=Generate Key[S/N]:
 if /I "%KEY%"=="S" (
     echo Gerando chave...
     ssh-keygen -t ed25519 -C !USER_EMAIL! -f %USERPROFILE%\.ssh\id_ed25519 -N "" -q
     echo ****************************************************************************************
     echo                                                                                        *
     echo                             Add Public Key On Github                                   *
     echo                                                                                        *
     type                        %USERPROFILE%\.ssh\id_ed25519.pub       
     echo                                                                                        *          
     echo ****************************************************************************************
) else (
        echo Cancelado
        )
exit /b

::============================================================= 

:_Main

call :verificar_git_instalado
@REM echo Retorno: !errorlevel!  

if !errorlevel!  EQU 1 (

    if not exist ".git"  (

            cls  

            call :config_user
            @REM call :generate_key
           @REM  echo !GIT!
            cmd /c !GIT! init -b main && !GIT! config user.name !USER_NAME! && !GIT! config user.email !USER_EMAIL! && !GIT! remote add origin !REMOTE!
            echo !DIRETORIO_GIT!>!FILE_PATH!

    ) else (
                echo ***************************************************************
                cmd /c !GIT! -v
                echo.
                <nul set /p= User: & cmd /c !GIT! config user.name
                <nul set /p= Email: & cmd /c !GIT! config user.email
                echo Project Path: !PROJETO_PATH!
                echo Public Key:
                type %USERPROFILE%\.ssh\id_ed25519.pub
                echo Remote: 
                cmd /c !GIT! remote -v
                ssh -T git@github.com
                echo.
                echo ***************************************************************
 
            )

   endlocal & (
            set "PATH=%PATH%;%DIRETORIO_GIT%\cmd"
           )
   exit /b  

) else (
        goto :final

       )
             
::=============================================================
:final
cls
echo ***************************************************************
echo *                                                             *
echo *                                                             *
echo *                        Git Finalizado                       * 
echo *                                                             *
echo *                                                             *
echo ***************************************************************
pause
exit 0
