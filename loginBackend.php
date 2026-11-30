<?php

if(isset($_POST['loginSubmit']))
    {
        $userName = $_POST['userName'];
        $Email = $_POST['Email'];
        $password = $_POST['password'];

        echo $userName, $Email, $password;
    }



?>