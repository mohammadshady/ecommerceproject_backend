<?php

include '../../connect.php';

$ordersid = filterRequest('ordersid');
$usersid = filterRequest('usersid');

$data = Array(
    "orders_status" => 1
);

updateData('orders' , $data , "orders_id = 51 AND orders_status = 0");
insertNotify('Success' , 'This Order was approved', 37 , 'users37' , 'none' , 'pendingorder');