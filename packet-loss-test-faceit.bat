@echo off
@cd /d "%~dp0"
set filename=packet_loss_test.txt

echo Teset has been started. Please wait.
echo %DATE% %TIME% > %filename%

:: List of IP servers
set nodes=85.114.146.1 fsn.icmp.hetzner.com 145.239.244.75 185.102.219.93 79.142.78.1 185.62.206.1 62.122.214.254

for %%i in (%nodes%) do (
    echo - Testing %%i...
    echo --------------------------------------- >> %filename%
    echo Node: %%i >> %filename%
    ping -n 50 %%i >> %filename%
    echo. >> %filename%
)

echo Test is finished. You can check out result saved in %filename% .
pause