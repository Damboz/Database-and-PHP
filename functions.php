<?php
require_once 'db_connect.php';

function getStudents($programId = null) {
    $pdo = getDBConnection();
    $sql = "SELECT s.student_id, s.regnumber, s.firstname, s.surname, s.gender, s.ProgramID 
            FROM students s WHERE 1=1";
    $params = [];
    
    if ($programId) {
        $sql .= " AND s.ProgramID = ?";
        $params[] = $programId;
    }
    
    $sql .= " ORDER BY s.surname, s.firstname";
    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

function getAllPrograms() {
    $pdo = getDBConnection();
    return $pdo->query("SELECT programId as programid, pname as pname FROM programs ORDER BY pname")->fetchAll(PDO::FETCH_ASSOC);
}

function getProgramName($programId) {
    $pdo = getDBConnection();
    $stmt = $pdo->prepare("SELECT pname FROM programs WHERE programid = ?");
    $stmt->execute([$programId]);
    $program = $stmt->fetch(PDO::FETCH_ASSOC);
    return $program['pname'] ?? 'N/A';
}

function addStudent($regnumber, $firstname, $surname, $gender, $programId) {
    $pdo = getDBConnection();
    $stmt = $pdo->prepare("INSERT INTO students (regnumber, firstname, surname, gender, ProgramID) VALUES (?, ?, ?, ?, ?)");
    return $stmt->execute([$regnumber, $firstname, $surname, $gender, $programId]);
}

function deleteStudent($student_id) {
    $pdo = getDBConnection();
    
    try {
        $pdo->beginTransaction();
        
        // Check if student exists first
        $check = $pdo->prepare("SELECT student_id FROM students WHERE student_id = ?");
        $check->execute([$student_id]);
        
        if ($check->rowCount() === 0) {
            throw new Exception("Student not found");
        }
        
        // Delete dependent records first
        $pdo->prepare("DELETE FROM finalgrades WHERE studentID = ?")->execute([$student_id]);
        
        // Now delete the student
        $stmt = $pdo->prepare("DELETE FROM students WHERE student_id = ?");
        $stmt->execute([$student_id]);
        
        $pdo->commit();
        return true;
    } catch (PDOException $e) {
        $pdo->rollBack();
        error_log("Delete error: " . $e->getMessage());
        throw new Exception("Database error during deletion");
    } catch (Exception $e) {
        throw $e;
    }
}
function getDSA301Performance() {
    $pdo = getDBConnection();
    $sql = "SELECT 
                p.pcode AS program_code,
                p.pname AS program_name,
                s.gender,
                COUNT(*) AS student_count,
                AVG(f.final_score) AS average_score,
                MIN(f.final_score) AS min_score,
                MAX(f.final_score) AS max_score
            FROM students s
            JOIN finalgrades f ON s.student_id = f.studentID
            JOIN programs p ON s.ProgramID = p.programid
            WHERE f.moduleID = 4
            GROUP BY p.pcode, p.pname, s.gender
            ORDER BY p.pcode, s.gender";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}
function getDSA301Performance1() {
    $pdo = getDBConnection();
    $sql = "SELECT 
    p.pcode AS program_code,
    p.pname AS program_name,
    s.gender,
    COUNT(*) AS student_count,
    AVG(f.final_score) AS average_score,
    MIN(f.final_score) AS min_score,
    MAX(f.final_score) AS max_score
FROM students s
JOIN finalgrades f ON s.student_id = f.studentID
JOIN programs p ON s.ProgramID = p.programid
JOIN module m ON f.moduleID = m.moduleID
WHERE m.moduleCode = 'DSA-301'
AND p.pcode IN ('BIS', 'BIT')
GROUP BY p.pcode, p.pname, s.gender
ORDER BY p.pcode, s.gender";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}
function getDistinctionStudents() {
    $pdo = getDBConnection();
    $sql = "SELECT 
                s.student_id, 
                s.regnumber, 
                s.firstname, 
                s.surname,
                p.pname AS program_name,
                AVG(f.final_score) AS average_score
            FROM students s
            JOIN finalgrades f ON s.student_id = f.studentID
            JOIN programs p ON s.ProgramID = p.programid
            GROUP BY s.student_id, s.regnumber, s.firstname, s.surname, p.pname
            HAVING AVG(f.final_score) >= 75
            ORDER BY average_score DESC";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}
function getStudentsFailedOPS2PassedDMS() {
    $pdo = getDBConnection();
    $sql = "SELECT 
    s.student_id,
    s.regnumber,
    CONCAT(s.firstname, ' ', s.surname) AS student_name,
    p.pname AS program_name,
    (SELECT f.final_score FROM finalgrades f JOIN module m ON f.moduleID = m.moduleID 
     WHERE f.studentID = s.student_id AND m.modulename = 'Database Management Systems') AS DMS_Score,
    (SELECT f.final_score FROM finalgrades f JOIN module m ON f.moduleID = m.moduleID 
     WHERE f.studentID = s.student_id AND m.modulename = 'Operating Systems II') AS OPS2_Score
FROM 
    students s
JOIN 
    programs p ON s.ProgramID = p.programid
WHERE 
    p.pname IN ('Information Technology', 'Management Information Systems')
    AND EXISTS (
        SELECT 1 FROM finalgrades f JOIN module m ON f.moduleID = m.moduleID
        WHERE f.studentID = s.student_id 
        AND m.modulename = 'Database Management Systems'
        AND f.final_score >= 50
    )
    AND EXISTS (
        SELECT 1 FROM finalgrades f JOIN module m ON f.moduleID = m.moduleID
        WHERE f.studentID = s.student_id 
        AND m.modulename = 'Operating Systems II'
        AND f.final_score < 50
    )
ORDER BY 
    p.pname, s.regnumber";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}
function getStudentsToRepeat() {
    $pdo = getDBConnection();
    $sql = "SELECT s.student_id, s.regnumber, s.firstname, s.surname, s.gender, 
                   p.pname AS program_name,
                   COUNT(f.moduleID) AS failed_modules_count,
                   GROUP_CONCAT(DISTINCT m.modulename SEPARATOR ', ') AS failed_modules
            FROM students s
            JOIN finalgrades f ON s.student_id = f.studentID
            JOIN programs p ON s.ProgramID = p.programid
            JOIN module m ON f.moduleID = m.moduleID
            WHERE f.final_score < 50
            GROUP BY s.student_id, s.regnumber, s.firstname, s.surname, s.gender, p.pname
            HAVING COUNT(f.moduleID) >= 2
            ORDER BY failed_modules_count DESC";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}
function getModuleClassification() {
    $pdo = getDBConnection();
    $sql = "SELECT 
    m.moduleCode,
    m.modulename,
    CASE 
        WHEN COUNT(DISTINCT p.pcode) > 1 THEN 'Both BIT and BIS'
        WHEN MAX(p.pcode) = 'BIT' THEN 'BIT only'
        WHEN MAX(p.pcode) = 'BIS' THEN 'BIS only'
    END AS program_status,
    GROUP_CONCAT(DISTINCT p.pname ORDER BY p.pcode SEPARATOR ' & ') AS programs,
    CONCAT(s.firstname, ' ', s.surname) AS lecturer_name
FROM 
    module m
JOIN 
    programs p ON m.programid = p.programid
LEFT JOIN 
    module ml ON m.moduleCode = ml.moduleCode
LEFT JOIN 
    lecturer l ON ml.lecturerID = l.lecturerID
LEFT JOIN 
    staff s ON l.staffID = s.staffID
GROUP BY 
    m.moduleCode, m.modulename, lecturer_name
ORDER BY 
    program_status, m.moduleCode";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}
function getStudentFailedModules($student_id) {
    $pdo = getDBConnection();
    $sql = "SELECT 
                m.moduleCode,
                m.modulename,
                f.final_score,
                CONCAT(m.moduleCode, ' - ', m.modulename, ' (', f.final_score, '%)') AS module_info
            FROM finalgrades f
            JOIN module m ON f.moduleID = m.moduleID
            WHERE f.studentID = ? AND f.final_score < 50
            ORDER BY m.moduleCode";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$student_id]);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}