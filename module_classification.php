<?php
$pageTitle = "Module Classification by Program";
// Get module classification by program
require_once 'functions.php';
$moduleClassification = getModuleClassification();



?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Module Classification</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    
<div class="section">
    <h2>Module Classification by Program</h2>
    
    <?php if (count($moduleClassification) > 0): ?>
        <table class="module-classification-table">
            <thead>
                <tr>
                    <th>Module Code</th>
                    <th>Module Name</th>
                    <th>Program Status</th>
                    <th>Programs</th>
                    <th>Lecturer Name</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($moduleClassification as $module): ?>
                    <tr class="status-<?php echo strtolower(str_replace(' ', '-', $module['program_status'])); ?>">
                        <td><?php echo htmlspecialchars($module['moduleCode']); ?></td>
                        <td><?php echo htmlspecialchars($module['modulename']); ?></td>
                        <td class="status-cell">
                            <?php echo htmlspecialchars($module['program_status']); ?>
                        </td>
                        <td><?php echo htmlspecialchars($module['programs']); ?></td>
                        <td><?php echo htmlspecialchars($module['lecturer_name']); ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p>No module classification data available.</p>
    <?php endif; ?>
</div>
</body>
</html>