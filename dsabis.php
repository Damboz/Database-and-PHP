<?php
$pageTitle = "DSA-301 Performance Comparison (BIS vs BIT)";
require_once 'functions.php';

$performanceData = getDSA301Performance1();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $pageTitle; ?></title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</head>
<body>
<div class="section">
    <h2>DSA-301 Performance Comparison (BIS vs BIT)</h2>
    
    <?php if (count($performanceData) > 0): ?>
        <table class="performance-comparison-table">
            <thead>
                <tr>
                    <th>Program Code</th>
                    <th>Program Name</th>
                    <th>Gender</th>
                    <th>Student Count</th>
                    <th>Average Score</th>
                    <th>Min Score</th>
                    <th>Max Score</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($performanceData as $row): ?>
                    <tr>
                        <td><?php echo htmlspecialchars($row['program_code']); ?></td>
                        <td><?php echo htmlspecialchars($row['program_name']); ?></td>
                        <td><?php echo htmlspecialchars($row['gender']); ?></td>
                        <td><?php echo htmlspecialchars($row['student_count']); ?></td>
                        <td><?php echo number_format($row['average_score'], 2); ?></td>
                        <td><?php echo htmlspecialchars($row['min_score']); ?></td>
                        <td><?php echo htmlspecialchars($row['max_score']); ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p>No performance data available for DSA-301.</p>
    <?php endif; ?>
    
    <div class="navigation-actions">
        <a href="index.php" class="btn btn-back">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
</div>
</body>
</html>