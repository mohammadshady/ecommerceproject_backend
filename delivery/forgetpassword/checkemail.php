<?php

    include '../../connect.php';

    $email = filterRequest('email');
    $verfiycode = 11111;


    $stmt = $con->prepare("SELECT * FROM delivery WHERE delivery_email = ?");
    $stmt->execute(array($email));
    $count = $stmt->rowCount();
    
    result($count);

    if($count > 0){
        $data = array("delivery_verifycode" => $verfiycode,);
        updateData('delivery' , $data , "delivery_email = '$email' ",false);
    }
    
