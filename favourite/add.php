<?php

include '../connect.php';

$itemsid = filterRequest("itemsid");
$usersid = filterRequest('usersid');

$data = array(
    "favourite_itemsid" => $itemsid ,
    "favourite_usersid" => $usersid,
);

insertData("favourite" , $data);