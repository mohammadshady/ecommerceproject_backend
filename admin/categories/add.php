<?php

include '../../connect.php';

$catname = filterRequest('name');
$catnamear = filterRequest('namear');

$imagename = imageUpload('../../upload/categories','files'); 

$data = array(
    'categories_name' => $catname,
    'categories_name_ar' => $catnamear,
    "categories_image" => $imagename,

);
insertData('categories' ,$data);