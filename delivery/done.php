<?php

include '../connect.php';

$ordersid = filterRequest('ordersid');
//$userid = filterRequest('userid');

$data = Array(
    "orders_status" => 4,
);

updateData('orders' , $data , "orders_id = $ordersid AND orders_status = 3");

//insertNotify('Success' , 'This Order done', $userid , 'users' . $userid , 'none' , 'none');
//sendGCM('Success' , 'This Order has been deliverd to customer' , 'services' ,'' ,'');