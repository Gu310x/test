@ECHO OFF 

:retry
SET /P no= Pressione 1 for FIXAR O IP ou 2 para IP AUTOMATICO:

IF "%no%"=="1" GOTO FIXO
IF "%no%"=="2" GOTO DHCP
rem if %no% is not 1 nor 2 then exit or goto :retry.
exit /b 0

:FIXO
netsh interface ipv4 set address name="Ethernet" source=static ^
      addr=192.168.0.240 mask=255.255.255.0 gateway=192.168.0.1
netsh interface ip add dns name="Ethernet" addr=192.168.0.1
netsh interface ip add dns name="Ethernet" addr=8.8.8.8 index=2
rem job done, then exit with a pause before
echo Configuracoes aplicadas com sucesso. Verifique o acesso ao MODULO DE ACESSO e feche esta janela.
pause
exit /b 0

:DHCP
netsh interface ip set address "Ethernet" dhcp
netsh interface ip set dns "Ethernet" dhcp
pause