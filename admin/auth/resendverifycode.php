<?php

    include '../../connect.php';

    $email = filterRequest('email');
    //$verfiycode = rand(10000,99999);
    $verfiycode = 11110;

    ///sendEmail($email, "Verify Code Ecommerce" , "Verify Code $verfiycode");


    $data = array('admin_verifycode'  => $verfiycode);
    updateData("admin" , $data ,"admin_email = '$email' " );

