
#!/bin/bash

set -e

cd "$(dirname "$0")/.."

controllers=(
    AuthController
    DashboardController
    DepartmentController
    BranchController
    PositionController
    EmployeeController
    EmployeeDocumentController
    EmployeeContractController
    RecruitmentController
    ApplicantController
    InterviewController
    AttendanceController
    AttendanceDeviceController
    ShiftController
    LeaveController
    LeaveApprovalController
    PayrollController
    PayrollApprovalController
    PayslipController
    LoanController
    PerformanceController
    TrainingController
    AssetController
    ExpenseController
    ReportController
    NotificationController
    UserController
    RoleController
    PermissionController
    AuditLogController
    AIController
)

for controller in "${controllers[@]}"; do
    file="app/Http/Controllers/Api/V1/${controller}.php"

    if [ -f "$file" ]; then
        echo "Skipping existing controller: ${controller}"
        continue
    fi

    echo "Generating API controller: ${controller}"

    php artisan make:controller "Api/V1/${controller}" --api
done

echo "API controller generation completed."
