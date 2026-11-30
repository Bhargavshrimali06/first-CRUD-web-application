<?php

include 'db.php';

if(isset($_POST['loginSubmit']))
    {
        $userName = $_POST['userName'];
        $Email = $_POST['Email'];
        $password = $_POST['password'];

        $sql = "SELECT customer_id, password_hash from customer WHERE Email = ? ";

        $stmt = mysqli_prepare($conn, $sql);

        mysqli_stmt_bind_param($stmt, "s", $Email);

        mysqli_stmt_execute($stmt);

        $result = $stmt->get_result();
        $row = $result->fetch_assoc();
        var_dump($row);
        
    }



?>