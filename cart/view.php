 <?php

include '../connect.php';

$usersid = filterRequest('usersid');

$data = getAllData('cartview' ,"cart_usersid = $usersid" ,null,false);

$stmt = $con->prepare("SELECT sum(itemsprice) as totalprice , sum(countitems) as totalcount  from cartview 
where cartview.cart_usersid = $usersid
group by cart_usersid"
);

$stmt->execute();

$datacountprice = $stmt->fetch(Pdo::FETCH_ASSOC);

$count  = $stmt->rowCount();
if($count > 0){
echo json_encode(array(
    "status" => "success",
    "datacart" => $data,
    "countprice" => $datacountprice,
));
}else{
            echo json_encode(array("status" => "failure"));

}

// CREATE OR REPLACE VIEW cartview AS
// SELECT SUM(items.items_price - items.items_price * items.itemsdis / 100) as itemsprice , COUNT(cart_itemsid) as countitems , cart.* , items.* FROM cart 
// INNER JOIN items ON items.items_id = cart.cart_itemsid
// WHERE cart_order = 0
// GROUP BY cart.cart_itemsid , cart.cart_usersid



