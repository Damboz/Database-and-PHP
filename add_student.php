<?php
require_once 'functions.php';


?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add student</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>

<body>
    
    
     <?php if (isset($error)): ?>
        <div class="error-message"><?php echo htmlspecialchars($error); ?></div>
    <?php endif; ?>
    
    <?php if (isset($success)): ?>
        <div class="success-message"><?php echo htmlspecialchars($success); ?></div>
    <?php endif; ?> 
     
<div class="section">
            <h2>Add New Student</h2>
            <form method="POST" action="addStudent.php">
                <div class="form-group">
                    <label for="regnumber">Registration Number</label>
                    <input type="text" id="regnumber" name="regnumber" required>
                </div>
                
                <div class="form-group">
                    <label for="firstname">First Name</label>
                    <input type="text" id="firstname" name="firstname" required>
                </div>
                
                <div class="form-group">
                    <label for="surname">Surname</label>
                    <input type="text" id="surname" name="surname" required>
                </div>
                
                <div class="form-group">
                    <label for="gender">Gender</label>
                    <select id="gender" name="gender" required>
                        <option value="">Select gender</option>
                        <option value="Male">M</option>
                        <option value="Female">F</option>
                        
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="pname">Program</label>
                    <select id="pname" name="pname" required>
                        <option value="">Select a program</option>
                        <option value="Information Technology">Information Technology</option>
                        <option value="Management Information Systems">Management Information Systems</option>
                        <?php foreach ($programs as $program): ?>
                            <option value="<?php echo $program['programid']; ?>">
                                <?php echo htmlspecialchars($program['pname']); ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                
                <div class="form-actions">
                    <button type="submit">Add Student</button>
                </div>
            </form>
            <div class="navigation-actions">
        <a href="index.php" class="btn btn-back">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
        </div>

    
</body>
</html>