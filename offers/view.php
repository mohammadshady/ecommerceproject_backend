
<?php

    include '../connect.php';


    $stmt = $con->prepare("SELECT itemsview.* , 1 as favourite , items_price - (items_price * items_discount / 100)  as itemsdiscountprice from itemsview 
    INNER JOIN favourite ON favourite.favourite_itemsid = itemsview.items_id
    Where items_discount != 0
    UNION ALL 
    SELECT * , 0 as favourite , items_price - (items_price * items_discount / 100)  as itemsdiscountprice from itemsview
    Where items_discount != 0 AND  items_id NOT IN (SELECT itemsview.items_id  from itemsview 
    INNER JOIN favourite ON favourite.favourite_itemsid = itemsview.items_id )
    " );

    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC);
    $count = $stmt->rowCount();

    if($count > 0 ){
        echo json_encode(array("status" => "success" , "data" => $data));
    }else{
        echo json_encode(array("status" => "failure"));

    }