@echo off
chcp 65001 > nul
setlocal

set JMETER=C:\Users\jmlim\AppData\Local\Programs\JMeter\bin\jmeter.bat
set JMX=C:\Users\jmlim\OneDrive\Desktop\JMeterPerformanceTest\test-plans\tmdb_popular_movie.jmx
set RESULTS=C:\Users\jmlim\OneDrive\Desktop\JMeterPerformanceTest\results\result.jtl
set REPORT=C:\Users\jmlim\OneDrive\Desktop\JMeterPerformanceTest\reports\html

echo [1/2] Running test...
if exist "%RESULTS%" del "%RESULTS%"
if exist "%REPORT%" rmdir /s /q "%REPORT%"

call "%JMETER%" -n -t "%JMX%" -l "%RESULTS%"

echo [2/2] Generating HTML report...
call "%JMETER%" -g "%RESULTS%" -o "%REPORT%"

echo Done! Opening report...
start "" "%REPORT%\index.html"

endlocal
