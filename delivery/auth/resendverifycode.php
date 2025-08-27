<?php

    include '../../connect.php';

    $email = filterRequest('email');
    //$verfiycode = rand(10000,99999);
    $verfiycode = 11110;

    ///sendEmail($email, "Verify Code Ecommerce" , "Verify Code $verfiycode");


    $data = array('delivery_verfiycode'  => $verfiycode);
    updateData("delivery" , $data ,"delivery_email = '$email' " );

