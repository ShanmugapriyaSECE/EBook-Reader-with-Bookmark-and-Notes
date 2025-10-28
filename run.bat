@echo off
echo Starting E-Book Reader Application...
echo.

REM Check if Java is available
java -version
if %errorlevel% neq 0 (
    echo Java is not installed or not in PATH
    pause
    exit /b 1
)

echo.
echo Compiling the application...
javac -cp "src/main/java" -d "target/classes" src/main/java/com/ebookreader/*.java src/main/java/com/ebookreader/controller/*.java src/main/java/com/ebookreader/model/*.java src/main/java/com/ebookreader/dao/*.java src/main/java/com/ebookreader/service/*.java src/main/java/com/ebookreader/util/*.java

if %errorlevel% neq 0 (
    echo Compilation failed
    pause
    exit /b 1
)

echo.
echo Compilation successful!
echo.
echo Note: This application requires JavaFX modules to run properly.
echo Please install Maven and run: mvn javafx:run
echo.
echo For now, we'll try to run the main class directly...
echo.

REM Try to run the main class
java -cp "target/classes;src/main/resources" com.ebookreader.Main

pause
