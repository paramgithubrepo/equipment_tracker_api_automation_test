@echo off
REM Create the reports folder if it doesn't exist
IF NOT EXIST "reports" (
    mkdir reports
)

REM Run the Newman collection with report path inside the reports folder
npx newman run "Merged_Equipment_API_Test_Suite.postman_collection.json" ^
  -e "equipment-api-env.postman_environment.json" ^
  --reporters cli,html ^
  --reporter-html-export "reports\merged-suite-report.html"

echo.
echo ✅ Collection execution completed.
echo 📄 HTML report saved in: reports\merged-suite-report.html
pause
