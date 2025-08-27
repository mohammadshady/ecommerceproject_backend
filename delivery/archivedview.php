<?php

include '../connect.php';

$ordersdelivery = filterRequest('deliveryid');

$data = getAllData('ordersview' ,"orders_status = 4 and orders_delivery = $ordersdelivery");