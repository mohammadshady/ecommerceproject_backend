<?php

    include '../connect.php';

    $username = filterRequest('username');
    $email = filterRequest('email');
    //$password = sha1($_POST['password']);  // use sh1 to encode(تشفير) password that encome from password request
    $password = filterRequest('password');
    $phone = filterRequest('phone');
    ///$verfiycode = rand(10000,99999);
    $verfiycode = 11111;

    $stmt = $con->prepare("SELECT * FROM users WHERE users_email = ? OR users_phone = ?");
    $stmt->execute( array ($email , $phone ));

    $count = $stmt->rowCount();

    if($count > 0){
        printFailure("email or phone exist");
    }else{

        $data = array(
            "users_name" => $username,
            "users_email" => $email,
            "users_phone" => $phone,
            "users_password" => $password,
            "users_verfiycode" => $verfiycode,

        );

        ///sendEmail($email, "Verify Code Ecommerce" , "Verify Code $verfiycode");
        insertData('users',$data);
    }