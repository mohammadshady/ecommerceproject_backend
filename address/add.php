<?php

include '../connect.php';

$userid = filterRequest("userid");
$name = filterRequest('name');
$lat = filterRequest('lat');
$long = filterRequest('long');
$city = filterRequest('city');
$street = filterRequest('street');


$data = array(
    "address_userid" => $userid ,
    "address_name" => $name,
    "address_lat" => $lat,
    "address_long" => $long,
    "address_city" => $city,
    "address_street" => $street,


);

insertData("address" , $data);