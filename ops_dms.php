<?php
$pageTitle = "Failed OPS2 but Passed DMS";
require_once 'functions.php';

$studentsFailAndpass = getStudentsFailedOPS2PassedDMS();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Failed OPS2 but Passed DMS</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</head>
<body>
<div class="section">
    <h2>Students Who Failed OPS2 but Passed DMS</h2>
    
    <?php if (count($studentsFailAndpass) > 0): ?>
        <table class="special-report-table">
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Reg Number</th>
                    <th>Student Name</th>
                    <th>Program</th>
                    <th>DMS Score</th>
                    <th>OPS2 Score</th>
                   
                </tr>
            </thead>
            <tbody>
                <?php foreach ($studentsFailAndpass as $student): ?>
                    <tr>
                        <td><?php echo $student['student_id']; ?></td>
                        <td><?php echo htmlspecialchars($student['regnumber']); ?></td>
                        <td><?php echo htmlspecialchars($student['student_name']); ?></td>
                        <td><?php echo htmlspecialchars($student['program_name']); ?></td>
                        <td><?php echo htmlspecialchars($student['DMS_Score']); ?></td>
                        <td><?php echo htmlspecialchars($student['OPS2_Score']); ?></td>
                        
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p>No students found who failed OPS2 but passed DMS.</p>
    <?php endif; ?>
    <div class="navigation-actions">
        <a href="index.php" class="btn btn-back">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
</div>
</body>
</html>