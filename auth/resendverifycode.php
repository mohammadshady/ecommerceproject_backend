<?php

    include '../connect.php';

    $email = filterRequest('email');
    //$verfiycode = rand(10000,99999);
    $verfiycode = 11110;

    ///sendEmail($email, "Verify Code Ecommerce" , "Verify Code $verfiycode");


    $data = array('users_verfiycode'  => $verfiycode);
    updateData("users" , $data ,"users_email = '$email' " );

