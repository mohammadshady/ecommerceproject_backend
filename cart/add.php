<?php

include '../connect.php';

$itemsid = filterRequest("itemsid");
$usersid = filterRequest('usersid');

$data = array(
    "cart_itemsid" => $itemsid ,
    "cart_usersid" => $usersid,
);

insertData("cart" , $data);