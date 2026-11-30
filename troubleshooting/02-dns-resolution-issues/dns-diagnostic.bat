
@echo off
title DNS Resolution Troubleshooting

echo ========================================
echo       DNS RESOLUTION TROUBLESHOOTING
echo ========================================
echo.

echo [TEST 1] Checking Public IP Connectivity
echo ----------------------------------------
ping -n 4 8.8.8.8
echo.

echo [TEST 2] Testing an Unreachable DNS Server
echo ----------------------------------------
nslookup -timeout=2 -retry=1 google.com 192.0.2.1
echo.

echo [TEST 3] Testing the Default DNS Server
echo ----------------------------------------
nslookup google.com
echo.

echo ========================================
echo             TESTS COMPLETED
echo ========================================

pause
