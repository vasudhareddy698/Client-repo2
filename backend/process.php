<?php
$errorMsg = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $username = trim($_POST["username"] ?? "");
    $password = trim($_POST["password"] ?? "");

    if ($username == "") {
        $errorMsg = "Username is required";
    } elseif ($password == "") {
        $errorMsg = "Password is required";
    } elseif (strlen($password) < 6) {
        $errorMsg = "Password must be at least 6 characters";
    } else {
        // ✅ Successful validation
        echo "<script>alert('Login successful!');</script>";
        // Here you would usually check credentials from a database
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
