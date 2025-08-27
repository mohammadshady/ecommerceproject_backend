<?php

include '../connect.php';

$itemsid = filterRequest("itemsid");
$usersid = filterRequest('usersid');

deleteData("cart" , "cart_id = (select cart_id from cart where cart_usersid = $usersid and cart_itemsid = $itemsid and cart_order = 0 limit 1)");