<?php

include '../connect.php';

$usersid = filterRequest('usersid');

getAllData('myfavourite', 'favourite_usersid = ?', array($usersid));