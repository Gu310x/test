@ECHO ON

:: Specs rede
set IP=192.168.0.222
set MASK=255.255.255.0
set GW=192.168.0.1
set DNS1=8.8.8.8
set DNS2=8.8.4.4


netsh interface ipv4 set address name="Ethernet" source=static addr=%IP% mask=%MASK% gateway=%GW%
netsh interface ipv4 add dns name="Ethernet" addr=%DNS1% validate=no
netsh interface ipv4 add dns name="Ethernet" addr=%DNS2% index=2 validate=no

:: ipconfig /flushdns

echo Configuracoes aplicadas com sucesso!

pause
exit /b 0