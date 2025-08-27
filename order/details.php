<?php

include "../connect.php";

$orderid = filterRequest('orderid');

getAllData('ordersdetailsview', "orders_id = $orderid");

