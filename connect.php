<?php 
$dsn = "mysql:host=localhost;dbname=ecommerce" ; //database source name
$user = "root" ;  //in localhost default user is root , root -> (يصل لكل المعلومات وليس له كلمه سر) له كل الصلاحيات
$pass = "" ; 
$option = array(
    PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES UTF8" // FOR supported Arabic lang
);

$countrowinpage = 9;

try {

    $con = new PDO($dsn , $user , $pass , $option ); 
    $con->setAttribute(PDO::ATTR_ERRMODE , PDO::ERRMODE_EXCEPTION) ;  //pdo = php data object

    //this header allow for http request access to backend without any problem
    header("Access-Control-Allow-Origin: *");
    header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With, Access-Control-Allow-Origin");
    header("Access-Control-Allow-Methods: POST, OPTIONS , GET");

    include 'function.php';

    if (!isset($notAuth)) {
      //to add security for api
      // checkAuthenticate();
   }
    


}catch(PDOException $e){
  echo $e->getMessage() ;      //( -> == .)  in dart
}

//the important part just (dsn , user ,pass)