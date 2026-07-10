@echo off
setlocal

set "MAVEN_DIR=%~dp0.maven"
set "MAVEN_ZIP=%~dp0maven.zip"
set "MVN_BIN=%MAVEN_DIR%\apache-maven-3.9.6\bin\mvn.cmd"

if not exist "%MVN_BIN%" (
    echo [Maven Setup] Maven not found. Downloading Apache Maven 3.9.6...
    powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip' -OutFile '%MAVEN_ZIP%'"
    if errorlevel 1 (
        echo [Error] Failed to download Maven. Please check your internet connection.
        exit /b 1
    )
    echo [Maven Setup] Extracting Maven...
    powershell -Command "Expand-Archive -Path '%MAVEN_ZIP%' -DestinationPath '%MAVEN_DIR%' -Force"
    if errorlevel 1 (
        echo [Error] Failed to extract Maven.
        del "%MAVEN_ZIP%"
        exit /b 1
    )
    del "%MAVEN_ZIP%"
    echo [Maven Setup] Maven installed successfully.
)

echo [Running] Executing maven command: mvn %*
call "%MVN_BIN%" %*
