<?php

include '../connect.php';

$ordersid = filterRequest('ordersid');
//$userid = filterRequest('userid');
$deliveryid = filterRequest('deliveryid');

$data = Array(
    "orders_status" => 3,
    "orders_delivery" => $deliveryid,
);

updateData('orders' , $data , "orders_status = 2 and orders_id = '$ordersid' ");

//insertNotify('Success' , 'This Order on the way111', $userid , 'users' . $userid , 'none' , 'none');
//sendGCM('Success' , 'This Order has been Accepted by' , 'services' ,'' ,'');

//sendGCM("Success" , "The Order Has been Accepted by delivery  " . $deliveryid , "delivery" , "none" , "none"); 