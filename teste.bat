@echo off

setlocal EnableDelayedExpansion

for /f "delims=" %%i in ('ssh -T git@githb-trabalho 2^>^&1') do (
    set resposta=%%i
     echo !resposta! | find "successfully authenticated" 
    if !errorlevel! == 0 (
        set OK=1
    ) else  (
            set OK=0
            echo nao conectou
         )
)
echo !OK!

set URL=git@github.com
for /f "delims=:" %%A in ("!URL!") do set RESULT=%%A

echo !RESULT!