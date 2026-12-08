@echo off
chcp 65001 > nul
setlocal

rem 이 파일이 있는 폴더 기준으로 경로를 잡아서, 어느 PC에서든 그대로 실행되게 함
set ROOT=%~dp0
set JMX=%ROOT%test-plans\tmdb_popular_movie.jmx
set RESULTS=%ROOT%results\result.jtl
set REPORT=%ROOT%reports\html

rem JMeter 위치: JMETER_HOME 환경변수가 있으면 그걸 쓰고, 없으면 PATH의 jmeter를 씀
if defined JMETER_HOME (set JMETER=%JMETER_HOME%\bin\jmeter.bat) else (set JMETER=jmeter)

rem TMDB API 키는 파일에 적지 않고 환경변수로 받음
if "%TMDB_API_KEY%"=="" (
  echo TMDB_API_KEY 환경변수를 먼저 설정하세요. 예: set TMDB_API_KEY=발급받은키
  exit /b 1
)

echo [1/2] Running test...
if exist "%RESULTS%" del "%RESULTS%"
if exist "%REPORT%" rmdir /s /q "%REPORT%"

call "%JMETER%" -n -t "%JMX%" -l "%RESULTS%" -JAPI_KEY=%TMDB_API_KEY%

echo [2/2] Generating HTML report...
call "%JMETER%" -g "%RESULTS%" -o "%REPORT%"

echo Done! Opening report...
start "" "%REPORT%\index.html"

endlocal
