<?php

    include '../connect.php';

    $search = filterRequest('search');

    getAllData('itemsview' , "items_name LIKE '%$search%' or items_name_ar LIKE '%$search%'");