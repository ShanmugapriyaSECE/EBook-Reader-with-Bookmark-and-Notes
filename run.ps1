Write-Host "Starting E-Book Reader Application..." -ForegroundColor Green
Write-Host ""

# Check if Java is available
Write-Host "Checking Java installation..."
java -version
if ($LASTEXITCODE -ne 0) {
    Write-Host "Java is not installed or not in PATH" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Java is available!" -ForegroundColor Green
Write-Host ""

# Create target directory
if (!(Test-Path "target\classes")) {
    New-Item -ItemType Directory -Path "target\classes" -Force
}

Write-Host "Compiling the application..."
Write-Host "Note: This application requires JavaFX modules to run properly." -ForegroundColor Yellow
Write-Host "For best results, please install Maven and run: mvn javafx:run" -ForegroundColor Yellow
Write-Host ""

# Try to compile
$javacArgs = @(
    "-cp", "src\main\java"
    "-d", "target\classes"
    "src\main\java\com\ebookreader\*.java"
    "src\main\java\com\ebookreader\controller\*.java"
    "src\main\java\com\ebookreader\model\*.java"
    "src\main\java\com\ebookreader\dao\*.java"
    "src\main\java\com\ebookreader\service\*.java"
    "src\main\java\com\ebookreader\util\*.java"
)

javac @javacArgs

if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation failed. Please check the errors above." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Compilation successful!" -ForegroundColor Green
Write-Host ""

Write-Host "To run the application properly, you need:" -ForegroundColor Cyan
Write-Host "1. Install Maven from https://maven.apache.org/download.cgi" -ForegroundColor Cyan
Write-Host "2. Add Maven to your PATH" -ForegroundColor Cyan
Write-Host "3. Run: mvn javafx:run" -ForegroundColor Cyan
Write-Host ""

Write-Host "Alternatively, you can run with Java directly (may have module issues):" -ForegroundColor Yellow
Write-Host "java -cp ""target\classes;src\main\resources"" com.ebookreader.Main" -ForegroundColor Yellow
Write-Host ""

Read-Host "Press Enter to exit"
