<?php

    include '../../connect.php';

    $email = filterRequest('email');
    $password = filterRequest('password');  // use sh1 to encode(تشفير) password that encome from password request

    $data = array( "delivery_password" => $password);
    updateData('delivery', $data , "delivery_email = '$email' ");
