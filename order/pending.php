<?php

include '../connect.php';

$userid = filterRequest('userid');

$data = getAllData('ordersview' ,"orders_userid = $userid and orders_status != 4");