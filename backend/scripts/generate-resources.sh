
#!/bin/bash

set -e

cd "$(dirname "$0")/.."

resources=(
    UserResource
    DepartmentResource
    BranchResource
    PositionResource
    EmployeeResource
    EmployeeContactResource
    EmployeeDocumentResource
    EmployeeContractResource
    JobVacancyResource
    ApplicantResource
    ApplicationResource
    InterviewResource
    AttendanceResource
    ShiftResource
    LeaveTypeResource
    LeaveApplicationResource
    LeaveBalanceResource
    SalaryStructureResource
    EmployeeSalaryResource
    PayrollPeriodResource
    PayrollResource
    PayrollItemResource
    PayslipResource
    PerformanceReviewResource
    TrainingProgramResource
    AssetResource
    ExpenseClaimResource
    ActivityLogResource
    AIConversationResource
)

for resource in "${resources[@]}"; do
    file="app/Http/Resources/${resource}.php"

    if [ -f "$file" ]; then
        echo "Skipping existing resource: ${resource}"
        continue
    fi

    echo "Generating API resource: ${resource}"

    php artisan make:resource "$resource"
done

echo "API resource generation completed."
