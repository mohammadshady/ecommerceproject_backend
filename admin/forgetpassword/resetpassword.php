<?php

    include '../../connect.php';

    $email = filterRequest('email');
    $password = filterRequest('password');  // use sh1 to encode(تشفير) password that encome from password request

    $data = array( "admin_password" => $password);
    updateData('admin', $data , "admin_email = '$email' ");
