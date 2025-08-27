<?php
    include '../connect.php';

    $userid = filterRequest("usersid");
    $addressid = filterRequest('addressid');
    $type = filterRequest('type');
    $paymentmethod = filterRequest('paymentmethod');
    $price = filterRequest('price');
    $deliveryprice = filterRequest('deliveryprice');
    $couponid = filterRequest('couponid');
    $status = filterRequest('status');
    $coupondiscount = filterRequest('discount');




    if($type == 1){
        $deliveryprice = 0;
    }

    $totalprice = $price + $deliveryprice;

    /// Check Coupon 

    $now = date("Y-m-d H:i:s");

    $checkcoupon = getData("coupon", "coupon_id = '$couponid' AND coupon_expiredate > '$now' AND coupon_count > 0  ", null,  false);


    if ($checkcoupon  > 0) {
        $totalprice =  $totalprice - $price * $coupondiscount / 100;
        $stmt = $con->prepare("UPDATE `coupon` SET  `coupon_count`= `coupon_count` - 1  WHERE coupon_id = '$couponid' ");
        $stmt->execute();
    }



    $data = array(
        "orders_userid" => $userid ,
        "orders_addressid" => $addressid,
        "orders_type" => $type,
        "orders_paymentmethod" => $paymentmethod,
        "orders_price" => $price,
        "orders_deliveryprice" => $deliveryprice,
        "orders_couponid" => $couponid,
        "orders_totalprice" => $totalprice,
        "orders_status" => $status,


    );

    $count = insertData("orders" , $data ,false);

    if($count > 0 ){
        $stmt = $con->prepare("SELECT MAX(orders_id) from orders");
        $stmt->execute();
        $maxid = $stmt->fetchColumn();

        $data = array(
            "cart_order" => $maxid
        );

        //$userid = intval($userid); // Sanitizing just in case
        //$where = "cart_usersid = {$userid} AND cart_order = 0";
        //updateData("cart", $data, $where);

        updateData("cart" , $data , "cart_usersid = $userid AND cart_order = 0");
    }

   