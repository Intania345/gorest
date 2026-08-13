# gorest
## api testing gorest

## GoRest API Automation Testing with Robot Framework

## Prerequisites
Ensure your operating system (macOS/Linux/Windows) has the following installed:
- **Python 3.x**
- **pip** (Python package installer)


## Setup & Installation

### 1. Clone / Prepare the Project Directory
Open **Terminal** and navigate to your project directory:
```bash
cd /path/to/your/project
```

### 2. Install Required Libraries
Run the following command to install Robot Framework and its supporting libraries:
```
pip install robotframework-requests
```
```
pip install robotframework robotframework-requests robotframework-faker
```


## How to execute
### Run the Entire Test Suite
Open Terminal and run:
```
robot api-test.robot
```

### Run a Specific Test Scenario
If you want to execute only one specific test case by tags:
```
robot -i Scenario1 api-test.robot
```
or
```
robot -i Scenario2 api-test.robot
```

## Evidence files
```
log.html
```
and
```
report.html
```

