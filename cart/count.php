<?php

include '../connect.php';

$itemsid = filterRequest("itemsid");
$usersid = filterRequest('usersid');

$stmt = $con->prepare("select count(cart.cart_id) as countitems from cart where cart_usersid = $usersid and cart_itemsid = $itemsid and cart_order = 0");
$stmt->execute();
$data = $stmt->fetchColumn();

$count = $stmt->rowCount();

if($count > 0){
    echo json_encode(array('status' => 'success' ,'data' => $data));
}else{
    echo json_encode(array('status' => 'success' ,'data' => '0'));

}



