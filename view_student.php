<?php
require_once 'functions.php';
// Get filter parameters
$programFilter = isset($_GET['program']) ? $_GET['program'] : null;

// Get filtered students
$students = getStudents($programFilter);
$programs = getAllPrograms();


// Check for messages
$success = isset($_GET['success']) ? $_GET['success'] : null;
$error = isset($_GET['error']) ? $_GET['error'] : null

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View students</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
     
<div class="section">
            <h2>Student List</h2>
             
        <?php if ($success): ?>
            <div class="alert alert-success"><?php echo htmlspecialchars($success); ?></div>
        <?php endif; ?>
        
        <?php if ($error): ?>
            <div class="alert alert-error"><?php echo htmlspecialchars($error); ?></div>
        <?php endif; ?> 
            
            <div class="filter-buttons">
                <a href="view_student.php" class="btn btn-filter">All Students</a>
                
                <div class="filter-group">
                    <h3>Filter by Program:</h3>
                    <?php foreach ($programs as $program): ?>
                        <a href="view_student.php?program=<?php echo $program['programid']; ?>" class="btn btn-filter">
                            <?php echo htmlspecialchars($program['pname']); ?>
                        </a>
                    <?php endforeach; ?>
                </div>
            </div>
            
            <?php if ($programFilter): ?>
                <div class="active-filters">
                    <h3>Current Filters:</h3>
                    <span class="filter-tag">
                        Program: <?php echo htmlspecialchars(getProgramName($programFilter)); ?>
                        <a href="view_student.php" class="remove-filter">×</a>
                    </span>
                </div>
            <?php endif; ?>
            
            <?php if (count($students) > 0): ?>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Reg Number</th>
                            <th>First Name</th>
                            <th>Surname</th>
                            <th>Gender</th>
                            <th>Program</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($students as $student): ?>
                            <tr>
                                <td><?php echo $student['student_id']; ?></td>
                                <td><?php echo htmlspecialchars($student['regnumber']); ?></td>
                                <td><?php echo htmlspecialchars($student['firstname']); ?></td>
                                <td><?php echo htmlspecialchars($student['surname']); ?></td>
                                <td><?php echo htmlspecialchars($student['gender']); ?></td>
                                <td><?php echo htmlspecialchars(getProgramName($student['ProgramID'])); ?></td>
                                <td>    <a href="deleteStudent.php?id=<?php echo $student['student_id']; ?>" 
   style="display: inline-block; 
          padding: 6px 12px; 
          background-color: #dc3545; 
          color: white; 
          text-decoration: none; 
          border-radius: 4px; 
          font-weight: 400; 
          text-align: center;
          cursor: pointer;
          border: 1px solid transparent;
          transition: background-color 0.3s ease;" 
   onmouseover="this.style.backgroundColor='#c82333'" 
   onmouseout="this.style.backgroundColor='#dc3545'"
   onclick="return confirm('Are you sure you want to delete this student? This action cannot be undone.');">
   Delete
</a>

                                   

                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            <?php else: ?>
                <p>No students found matching your criteria.</p>
            <?php endif; ?>
        </div>
        <div class="navigation-actions">
    <a href="index.php" class="btn btn-back">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>
</div>

</body>
</html>