<?php
$pageTitle = "Students with Distinction";
require_once 'functions.php';

// Get data
$students = getDistinctionStudents();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Students with Distinction</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>



<div class="section">
    <h2>Students with Distinction </h2>
    
    <?php if (count($students) > 0): ?>
        <table class="distinction-table">
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Reg Number</th>
                    <th>First Name</th>
                    <th>Surname</th>
                    <th>Program</th>
                    <th>Average Score</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($distinctionStudents as $student): ?>
                    <tr>
                        <td><?php echo $student['student_id']; ?></td>
                        <td><?php echo htmlspecialchars($student['regnumber']); ?></td>
                        <td><?php echo htmlspecialchars($student['firstname']); ?></td>
                        <td><?php echo htmlspecialchars($student['surname']); ?></td>
                        <td><?php echo htmlspecialchars($student['program_name']); ?></td>
                        <td><?php echo number_format($student['average_score'], 2); ?>%</td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p>No students have achieved distinction status yet.</p>
    <?php endif; ?>
    <div class="navigation-actions">
    <a href="index.php" class="btn btn-back">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>
</div>
</div>

</body>
</html>