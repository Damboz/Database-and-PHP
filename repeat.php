<?php
$pageTitle = "Students to Repeat";
require_once 'functions.php';

// Get students who need to repeat modules (≥2 fails)
$studentsToRepeat = getStudentsToRepeat();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <title>Document</title>
</head>
<body>


<div class="report-results">
    <!-- Similar structure as distinction.php -->
</div>
<div class="section">
    <h2>Students Who Need to Repeat Modules </h2>
    
    <?php if (count($studentsToRepeat) > 0): ?>
        <table class="repeat-table">
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Reg Number</th>
                    <th>Name</th>
                    <th>Gender</th>
                    <th>Program</th>
                    <th>Failed Modules Count</th>
                    <th>Failed Modules</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($studentsToRepeat as $student): ?>
                    <tr>
                        <td><?php echo $student['student_id']; ?></td>
                        <td><?php echo htmlspecialchars($student['regnumber']); ?></td>
                        <td><?php echo htmlspecialchars($student['firstname'] . ' ' . $student['surname']); ?></td>
                        <td><?php echo htmlspecialchars($student['gender']); ?></td>
                        <td><?php echo htmlspecialchars($student['program_name']); ?></td>
                        <td class="fail-count"><?php echo $student['failed_modules_count']; ?></td>
                        <td><?php echo htmlspecialchars($student['failed_modules']); ?></td>
                        <td>
                           <a href="student_details.php?id=<?php echo $student['student_id']; ?>" 
                          class="btn btn-small" 
                         title="View failed module details">
                         View Details
                         </a>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p>No students found with multiple failed modules.</p>
    <?php endif; ?>
    <div class="navigation-actions">
    <a href="index.php" class="btn btn-back">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>
</div>
</div>
      
</body>
</html>