<?php

include '../connect.php';


$name = filterRequest("name");
$now = date("Y-m-d H:i:s");


getAllData('coupon' , "coupon_name = '$name' and coupon_count > 0 and coupon_expiredate > '$now' ");