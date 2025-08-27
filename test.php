<?php 

include 'connect.php';


// $table = "users";
// /// $name = filterRequest("namerequest");
// $data = array( 
// "users_name" => "wael",
// "users_email" => "wael@gmail.com",
// "users_phone" => "324234",
// "users_verfiycode" => "3243243",       
// );
// $count = insertData($table , $data);

//getAllData('users',"1 = 1");


 sendFCMNotification("Hello33!", "This is a test message", "users", "none", "none");
 echo "send";

// $ordersid = filterRequest('ordersid');
// $usersid = filterRequest('usersid');

// $data = Array(
//     "orders_status" => 1
// );

// updateData('orders' , $data , "orders_id = $ordersid AND orders_status = 0");
// insertNotify('Success' , 'This Order was approved', $usersid , 'users37' , 'none' , 'pendingorder');
?>