<?php

include '../connect.php';

$favouriteid = filterRequest('favouriteid');

deleteData('favourite' , "favourite_id = $favouriteid ");