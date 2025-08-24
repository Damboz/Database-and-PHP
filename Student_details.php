<?php
require_once 'functions.php';

$student_id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

// Get student basic info
$pdo = getDBConnection();
$student = $pdo->prepare("SELECT s.*, p.pname AS program_name 
                         FROM students s 
                         JOIN programs p ON s.ProgramID = p.programid 
                         WHERE s.student_id = ?");
$student->execute([$student_id]);
$student = $student->fetch(PDO::FETCH_ASSOC);

// Get failed modules
$failedModules = getStudentFailedModules($student_id);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Failed Modules</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    <div class="container">
        <h1>Student Failed Modules Details</h1>
        
        <?php if ($student): ?>
            <div class="student-info">
                <h2><?php echo htmlspecialchars($student['firstname'] . ' ' . $student['surname']); ?></h2>
                <p><strong>Registration Number:</strong> <?php echo htmlspecialchars($student['regnumber']); ?></p>
                <p><strong>Program:</strong> <?php echo htmlspecialchars($student['program_name']); ?></p>
            </div>
            
            <div class="section">
                <h3>Failed Modules</h3>
                
                <?php if (count($failedModules) > 0): ?>
                    <table class="marks-table">
                        <thead>
                            <tr>
                                <th>Module Code</th>
                                <th>Module Name</th>
                                <th>Score</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($failedModules as $module): ?>
                                <tr>
                                    <td><?php echo htmlspecialchars($module['moduleCode']); ?></td>
                                    <td><?php echo htmlspecialchars($module['modulename']); ?></td>
                                    <td class="<?php echo $module['final_score'] < 40 ? 'critical-fail' : 'fail'; ?>">
                                        <?php echo $module['final_score']; ?>%
                                    </td>
                                    <td>Failed</td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                <?php else: ?>
                    <p>No failed modules found for this student.</p>
                <?php endif; ?>
            </div>
            
            
        <?php else: ?>

            <div class="alert error">Student not found.</div>
            
        <?php endif; ?>
        
    </div>
    </div>
    <div class="navigation-actions">
            <a href="repeat.php" class="btn btn-back">Go back to Student Repeat List</a>
            </div>
    
    <div class="navigation-actions">
    <a href="index.php" class="btn btn-back">
        <i class="fas fa-arrow-left"></i> Go on Top
    </a>
</div>
</body>
</html>