<?php

    include 'connect.php';

    $alldata = array();

    $alldata['status'] = 'success';

    $offers = getAllData('offers',null,null,false);
    $categories = getAllData('categories',null,null,false);
    $items = getAllData('topsellingview','1 = 1 order by  countitems desc',null,false);


    $alldata['offers'] = $offers;
    $alldata['categories'] = $categories;
    $alldata['items'] = $items;




    echo json_encode($alldata);
