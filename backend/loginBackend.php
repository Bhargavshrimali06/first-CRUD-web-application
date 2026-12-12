<?php

include 'db.php';

session_start();

if(isset($_POST['loginSubmit']))
    {
       
        $Email = $_POST['Email'];
        $password = $_POST['password'];

        $sql = "SELECT customer_id, password_hash from customer WHERE Email = ? ";

        $stmt = mysqli_prepare($conn, $sql);

        mysqli_stmt_bind_param($stmt, "s", $Email);

        mysqli_stmt_execute($stmt);

        $result = $stmt->get_result();
        $row = $result->fetch_assoc();

        if ($row == null || !password_verify($password, $hash_code = $row['password_hash']))
            {
                echo "Email or password invalid";
            } else 
            {
                $_SESSION;
                echo "succeful";
            }


        
    }



?>