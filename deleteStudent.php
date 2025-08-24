<?php
require_once 'functions.php';

if ($_SERVER['REQUEST_METHOD'] === 'GET' && isset($_GET['id'])) {
    try {
        $student_id = (int)$_GET['id'];
        
        if (deleteStudent($student_id)) {
            header("Location: index.php?success=Student+deleted+successfully");
        } else {
            header("Location: index.php?error=Student+not+found");
        }
    } catch (Exception $e) {
        header("Location: index.php?error=" . urlencode($e->getMessage()));
    }
    exit();
}

header("Location: index.php");
exit();
?>