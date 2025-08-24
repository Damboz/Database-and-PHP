<?php
require_once 'functions.php';

require_once 'db_connect.php';



if (isset($_GET['delete_error'])) {
    $error = "Failed to delete student: " . htmlspecialchars($_GET['delete_error']);
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
<div class="container">
        <h1>Mubas Assessment Module</h1>
       
       
    </div>
<div class="report-dashboard">
    <h2>Student Reports Dashboard</h2>
    
    <div class="report-buttons">
    <a href="add_student.php" class="report-btn">
            <i class="fa fa-plus"></i> Add Student
        </a>
    <a href="view_student.php" class="report-btn">
            <i class="fa fa-eye"></i> View students
        </a>
        <a href="distinction.php" class="report-btn">
            <i class="fas fa-award"></i> Students with Distinction
        </a>

        
        <a href="ops_dms.php" class="report-btn">
            <i class="fas fa-exchange-alt"></i> Failed OPS2 but Passed DMS
        </a>
        
        <a href="module_classification.php" class="report-btn">
            <i class="fa fa-object-group"></i> Module Classification
        </a>
        <a href="repeat.php" class="report-btn">
            <i class="fas fa-redo"></i> Students to Repeat
        </a>
        <a href="dsabis.php" class="report-btn">
        <i class="fas fa-project-diagram"></i>BIS and BIT DSA-301 Performance Comparison
        
        </a>
        
        <a href="bisGradeBook.php" class="report-btn">
            <i class="fas fa-book"></i> BIS GRADE BOOK
        </a>
    
    </div>
    <div class="navigation-actions">
    <a href="index.php" class="btn btn-back">
        <i class="fa fa-long-arrow-up"></i> Go on Top
    </a>
</div>
</div>
    
</body>
</html>