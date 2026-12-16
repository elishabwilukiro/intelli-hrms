#!/bin/bash

# IntelliHR model generation script

set -e

# Ensure the script runs from the Laravel backend directory
if [ ! -f "artisan" ]; then
    echo "Error: Laravel artisan file not found."
    echo "Run this script from the Laravel backend directory."
    exit 1
fi

echo "Generating IntelliHR models..."

models=(
    Department
    Branch
    Position
    Employee
    EmployeeContact
    EmployeeAddress
    EmployeeDocument
    EmployeeContract
    JobVacancy
    Applicant
    Application
    AttendanceRecord
    Shift
    LeaveType
    LeaveApplication
    SalaryStructure
    EmployeeSalary
    PayrollPeriod
    PayrollRun
    PayrollItem
    Payslip
    PerformanceReview
    TrainingProgram
    Asset
    ExpenseClaim
    ActivityLog
    SystemSetting
)

for model in "${models[@]}"; do
    echo "Creating model: $model"

    php artisan make:model "$model" -m
done

echo "-----------------------------------"
echo "IntelliHR models generated."
echo "Migration files created in database/migrations/"