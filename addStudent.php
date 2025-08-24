<?php
require_once 'functions.php';

// In your current file (the one you shared)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $regnumber = trim($_POST['regnumber']);
        $firstname = trim($_POST['firstname']);
        $surname = trim($_POST['surname']);
        $gender = $_POST['gender'];
        $programID = $_POST['pname']; // Changed from pname to programID
        
        // Basic validation
        if (empty($regnumber) || empty($firstname) || empty($surname) || empty($gender) || empty($programID)) {
            throw new Exception("All fields are required");
        }
        
        if (addStudent($regnumber, $firstname, $surname, $gender, $programID)) {
            header("Location: index.php?success=Student+added+successfully");
        } else {
            throw new Exception("Failed to add student");
        }
    } catch (Exception $e) {
        header("Location: index.php?error=" . urlencode($e->getMessage()));
    }
    exit();
}