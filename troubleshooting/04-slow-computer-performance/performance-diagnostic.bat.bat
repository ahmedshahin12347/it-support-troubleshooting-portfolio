
@echo off
title Slow Computer Performance Assessment

echo ==========================================
echo       SLOW COMPUTER PERFORMANCE CHECK
echo ==========================================
echo.

echo [TEST 1] CPU Usage
echo ------------------------------------------
wmic cpu get LoadPercentage
echo.

echo [TEST 2] Physical Memory Information
echo ------------------------------------------
wmic OS get FreePhysicalMemory,TotalVisibleMemorySize /Value
echo.

echo [TEST 3] Disk Space Information
echo ------------------------------------------
wmic logicaldisk get Caption,FreeSpace,Size
echo.

echo [TEST 4] Processes Using the Most Memory
echo ------------------------------------------
powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 ProcessName,Id,@{Name='MemoryMB';Expression={[math]::Round($_.WorkingSet64 / 1MB,2)}} | Format-Table -AutoSize"
echo.

echo ==========================================
echo             ASSESSMENT COMPLETED
echo ==========================================
pause
