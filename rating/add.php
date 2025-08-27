<?php

include "../connect.php";


$orderid = filterRequest('id');

$rating = filterRequest('rating');
$note = filterRequest('note');

$data = array(
    'orders_rating' => $rating,
    'orders_ratingnote' => $note,
);

updateData('orders',$data , "orders_id = $orderid");