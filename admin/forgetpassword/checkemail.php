<?php

    include '../../connect.php';

    $email = filterRequest('email');
    $verfiycode = 11111;


    $stmt = $con->prepare("SELECT * FROM admin WHERE admin_email = ?");
    $stmt->execute(array($email));
    $count = $stmt->rowCount();
    
    result($count);

    if($count > 0){
        $data = array("admin_verifycode" => $verfiycode,);
        updateData('admin' , $data , "admin_email = '$email' ",false);
    }
    
