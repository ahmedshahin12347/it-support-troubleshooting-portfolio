
@echo off
echo ===== NETWORK CONFIGURATION =====
ipconfig
echo.
echo ===== GATEWAY CONNECTIVITY =====
ping 192.168.1.1
echo.
echo ===== PUBLIC IP CONNECTIVITY =====
ping 8.8.8.8
echo.
echo ===== DNS RESOLUTION =====
nslookup google.com
echo.
echo ===== DOMAIN CONNECTIVITY =====
ping google.com
pause
