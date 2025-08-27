<?php

include '../connect.php';


$addressid = filterRequest('addressid');
$name = filterRequest('name');
$lat = filterRequest('lat');
$long = filterRequest('long');
$city = filterRequest('city');
$street = filterRequest('street');


$data = array(
    "address_name" => $name,
    "address_lat" => $lat,
    "address_long" => $long,
    "address_city" => $city,
    "address_street" => $street,


);

updateData("address" , $data , "address_id  = $addressid");