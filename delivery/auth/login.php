<?php

    include '../../connect.php';



    $email = filterRequest('email');
    //$password = sha1($_GET['password']);     // use sh1 to encode(تشفير) password

   
    $password = filterRequest('password');  
    
    

    getData('delivery', "delivery_email = ? AND delivery_password = ? " , array ($email , $password ));
