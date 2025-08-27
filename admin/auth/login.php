<?php

    include '../../connect.php';



    $email = filterRequest('email');
    //$password = sha1($_GET['password']);     // use sh1 to encode(تشفير) password

   
    $password = filterRequest('password');  
    
    

    getData('admin', "admin_email = ? AND admin_password = ? " , array ($email , $password ));
