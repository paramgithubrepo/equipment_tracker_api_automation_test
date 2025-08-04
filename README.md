# 🚀 Equipment API Test Suite

This project contains an automated Postman test suite for Equipment Tracker APIs using [Newman](https://www.npmjs.com/package/newman).

## 📦 Prerequisites

- Node.js installed: https://nodejs.org/
- Newman and HTML reporter:

```bash
npm install -g newman
npm install -g newman-reporter-html
```

> ✅ If using `npx`, local install also works.

## 📁 Folder Structure

```
project-root/
├── Merged_Equipment_API_Test_Suite.postman_collection.json
├── equipment-api-env.postman_environment.json
├── run-suite.bat         (for Windows users)
├── reports/
│   └── merged-suite-report.html (generated after run)
```

## ▶️ How to Run the Test Suite on Windows

1. Open Command Prompt in the project folder
2. Run:

```cmd
run-suite.bat
```

> 💡 This will:
>
> - Run all tests in the merged Postman collection
> - Use the environment file for variables like base URL and equipment ID
> - Create a `reports/` folder if it doesn't exist
> - Generate an HTML report in the `reports/` folder

Or run from the terminal with the below command
npx newman run "Equipment_API_Test_Suite.postman_collection.json" \ -e "equipment-api-env.postman_environment.json" \ --reporters cli,html \ --reporter-html-export merged-suite-report.html

## 📊 View the Report

After execution, open:

```
reports\merged-suite-report.html
```

…in any browser.

## 🧪 What’s Covered

- ✅ Create Equipment
- ✅ Update Equipment Status
- ✅ Get All Equipment
- ✅ Get Equipment History
