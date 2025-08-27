<?php

    include '../connect.php';

    $email = filterRequest('email');
    $password = sha1($_POST['password']);  // use sh1 to encode(تشفير) password that encome from password request

    $data = array( "password" => $password);
    updateData('users', $data , "users_email = '$email' ");
