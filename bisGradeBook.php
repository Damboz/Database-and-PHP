<?php
$host = "localhost";
$username = "root";
$password = ""; 
$database = "mubas";

$conn = new mysqli($host, $username, $password, $database);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "
SELECT 
    s.regnumber AS 'Registration_Number',
    CONCAT(s.firstname, ' ', s.surname) AS 'Student_Name',
    MAX(CASE WHEN m.moduleCode = 'DMS-301' THEN f.final_score ELSE NULL END) AS 'DMS-301',
    MAX(CASE WHEN m.moduleCode = 'OPS-301' THEN f.final_score ELSE NULL END) AS 'OPS-301',
    MAX(CASE WHEN m.moduleCode = 'WEB-301' THEN f.final_score ELSE NULL END) AS 'WEB-301',
    MAX(CASE WHEN m.moduleCode = 'DSA-301' THEN f.final_score ELSE NULL END) AS 'DSA-301',
    MAX(CASE WHEN m.moduleCode = 'COA-301' THEN f.final_score ELSE NULL END) AS 'COA-301',
    MAX(CASE WHEN m.moduleCode = 'FIN-301' THEN f.final_score ELSE NULL END) AS 'FIN-301',
    MAX(CASE WHEN m.moduleCode = 'OPS-302' THEN f.final_score ELSE NULL END) AS 'OPS-302',
    MAX(CASE WHEN m.moduleCode = 'PRG-306' THEN f.final_score ELSE NULL END) AS 'PRG-306',
    MAX(CASE WHEN m.moduleCode = 'SYS-301' THEN f.final_score ELSE NULL END) AS 'SYS-301',
    MAX(CASE WHEN m.moduleCode = 'RES-301' THEN f.final_score ELSE NULL END) AS 'RES-301',
    MAX(CASE WHEN m.moduleCode = 'FIN-302' THEN f.final_score ELSE NULL END) AS 'FIN-302',
    MAX(CASE WHEN m.moduleCode = 'COA-302' THEN f.final_score ELSE NULL END) AS 'COA-302',
    CASE 
        WHEN SUM(CASE WHEN f.final_score < 50 THEN 1 ELSE 0 END) = 0 THEN 'Pass'
        WHEN SUM(CASE WHEN f.final_score < 50 THEN 1 ELSE 0 END) = 1 THEN 'Referred'
        ELSE 'Repeat'
    END AS 'Overall_Status'
FROM 
    students s
JOIN 
    finalgrades f ON s.student_id = f.studentID
JOIN 
    module m ON f.moduleID = m.moduleID
JOIN 
    programs p ON s.ProgramID = p.programid
WHERE 
    p.pname = 'Management Information Systems'
GROUP BY 
    s.regnumber, s.firstname, s.surname
ORDER BY 
    s.regnumber;
";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Grade Book - MIS</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style> 
        .pass { color: green; }
        .fail { color: red; }
        .referred { color: orange; }
        .repeat { color: darkred; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #3498db; color: white; }
    </style> 
</head>
<body>
    <h1>BIS Grade Book</h1>
    <table>
        <thead>
            <tr>
                <th rowspan="2">Reg Number</th>
                <th rowspan="2">Student Name</th>
                <th colspan="6" class="semester-header">Semester 1</th>
                <th colspan="6" class="semester-header">Semester 2</th>
                <th rowspan="2">Status</th>
            </tr>
            <tr>
                <!-- Semester 1 Modules -->
                <th>DMS-301</th>
                <th>OPS-301</th>
                <th>WEB-301</th>
                <th>DSA-301</th>
                <th>COA-301</th>
                <th>FIN-301</th>
                
                <!-- Semester 2 Modules -->
                <th>OPS-302</th>
                <th>PRG-306</th>
                <th>SYS-301</th>
                <th>RES-301</th>
                <th>FIN-302</th>
                <th>COA-302</th>
            </tr>
        </thead>
        <tbody>
            <?php if ($result && $result->num_rows > 0): ?>
                <?php while($row = $result->fetch_assoc()): ?>
                    <tr>
                        <td><?= htmlspecialchars($row['Registration_Number']) ?></td>
                        <td><?= htmlspecialchars($row['Student_Name']) ?></td>
                        
                        <!-- Semester 1 Scores -->
                        <td><?= htmlspecialchars($row['DMS-301']) ?></td>
                        <td><?= htmlspecialchars($row['OPS-301']) ?></td>
                        <td><?= htmlspecialchars($row['WEB-301']) ?></td>
                        <td><?= htmlspecialchars($row['DSA-301']) ?></td>
                        <td><?= htmlspecialchars($row['COA-301']) ?></td>
                        <td><?= htmlspecialchars($row['FIN-301']) ?></td>
                        
                        <!-- Semester 2 Scores -->
                        <td><?= htmlspecialchars($row['OPS-302']) ?></td>
                        <td><?= htmlspecialchars($row['PRG-306']) ?></td>
                        <td><?= htmlspecialchars($row['SYS-301']) ?></td>
                        <td><?= htmlspecialchars($row['RES-301']) ?></td>
                        <td><?= htmlspecialchars($row['FIN-302']) ?></td>
                        <td><?= htmlspecialchars($row['COA-302']) ?></td>
                        
                        <td class="<?= strtolower($row['Overall_Status']) ?>">
                            <?= $row['Overall_Status'] ?>
                        </td>
                    </tr>
                <?php endwhile; ?>
            <?php else: ?>
                <tr><td colspan="15">No records found.</td></tr>
            <?php endif; ?>
        </tbody>
    </table>
    
    <div class="navigation-actions">
        <a href="index.php" class="btn btn-back">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
        <a href="bisGradeBook.php" class="btn btn-back">
            <i class="fa fa-long-arrow-up"></i> Go on Top
        </a>
    </div>
</body>
</html>

<?php $conn->close(); ?>