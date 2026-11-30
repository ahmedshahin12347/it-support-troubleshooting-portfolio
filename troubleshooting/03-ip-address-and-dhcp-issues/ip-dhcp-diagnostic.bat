
@echo off
title IP Address and DHCP Troubleshooting

echo ==========================================
echo      IP ADDRESS AND DHCP TROUBLESHOOTING
echo ==========================================
echo.

echo [TEST 1] Checking Complete IP Configuration
echo ------------------------------------------
ipconfig /all
echo.

echo [TEST 2] Checking Current IP Configuration
echo ------------------------------------------
ipconfig
echo.

echo [TEST 3] Testing Default Gateway Connectivity
echo ------------------------------------------
ping -n 4 192.168.1.1
echo.

echo ==========================================
echo               TESTS COMPLETED
echo ==========================================
pause
