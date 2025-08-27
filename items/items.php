
<?php

    include '../connect.php';

    $categoryid = filterRequest("categoryid");
    $userid = filterRequest('userid');

    $stmt = $con->prepare("SELECT itemsview.* , 1 as favourite , items_price - (items_price * items_discount / 100)  as itemsdiscountprice from itemsview 
    INNER JOIN favourite ON favourite.favourite_itemsid = itemsview.items_id AND favourite.favourite_usersid = $userid
    Where categories_id = $categoryid
    UNION ALL 
    SELECT * , 0 as favourite , items_price - (items_price * items_discount / 100)  as itemsdiscountprice from itemsview
    Where categories_id = $categoryid AND  items_id NOT IN (SELECT itemsview.items_id  from itemsview 
    INNER JOIN favourite ON favourite.favourite_itemsid = itemsview.items_id AND favourite.favourite_usersid = $userid)
    " );

    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC);
    $count = $stmt->rowCount();

    if($count > 0 ){
        echo json_encode(array("status" => "success" , "data" => $data));
    }else{
        echo json_encode(array("status" => "failure"));

    }



