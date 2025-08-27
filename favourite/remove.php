<?php

include '../connect.php';

$itemsid = filterRequest("itemsid");
$usersid = filterRequest('usersid');

deleteData("favourite" , "favourite_itemsid = $itemsid and favourite_usersid = $usersid ");