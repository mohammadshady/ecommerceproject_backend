<?php

// ==========================================================
//  Copyright Reserved Wael Wael Abo Hamza (Course Ecommerce)
// ==========================================================

define("MB", 1048576);

function filterRequest($requestname)
{
    if (isset($_POST[$requestname])) {
        return htmlspecialchars(strip_tags($_POST[$requestname]));
    } elseif (isset($_GET[$requestname])) {
        return htmlspecialchars(strip_tags($_GET[$requestname]));
    }
    return null;
  //return  htmlspecialchars(strip_tags($_GET[$requestname]));
}

function getAllData($table, $where = null, $values = null , $json = true)
{
    global $con;
    $data = array();
    if($where == null){
        $stmt = $con->prepare("SELECT  * FROM $table ");

    }else{
        $stmt = $con->prepare("SELECT  * FROM $table WHERE   $where ");

    }
    $stmt->execute($values);
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC);
    $count  = $stmt->rowCount();
    if($json == true){
        if ($count > 0){
            echo json_encode(array("status" => "success", "data" => $data));
        } else {
            echo json_encode(array("status" => "failure"));
        }
        return $count;
    }else{
        if ($count > 0){
            return $data;
        } else {
            return json_encode(array("status" => "failure"));
        }

    }
    
}

function getData($table, $where = null, $values = null ,$json = true)
{
    global $con;
    $data = array();
    $stmt = $con->prepare("SELECT  * FROM $table WHERE   $where ");
    $stmt->execute($values);
    $data = $stmt->fetch(PDO::FETCH_ASSOC);
    $count  = $stmt->rowCount();
    if($json){
        if ($count > 0){
            echo json_encode(array("status" => "success", "data" => $data));
        } else {
            echo json_encode(array("status" => "failure"));
        }
    }else{
        return $count;

    }
}

function insertData($table, $data, $json = true)
{
    global $con;
    foreach ($data as $field => $v)
        $ins[] = ':' . $field;
    $ins = implode(',', $ins);
    $fields = implode(',', array_keys($data));
    $sql = "INSERT INTO $table ($fields) VALUES ($ins)";

    $stmt = $con->prepare($sql);
    foreach ($data as $f => $v) {
        $stmt->bindValue(':' . $f, $v);
    }
    $stmt->execute();
    $count = $stmt->rowCount();
    if ($json == true) {
    if ($count > 0) {
        echo json_encode(array("status" => "success"));
    } else {
        echo json_encode(array("status" => "failure"));
    }
  }
    return $count;
}


function updateData($table, $data, $where, $json = true)
{
    global $con;
    $cols = array();
    $vals = array();

    foreach ($data as $key => $val) {
        $vals[] = "$val";
        $cols[] = "`$key` =  ? ";
    }
    $sql = "UPDATE $table SET " . implode(', ', $cols) . " WHERE $where";

    $stmt = $con->prepare($sql);
    $stmt->execute($vals);
    $count = $stmt->rowCount();
    if ($json == true) {
    if ($count > 0) {
        echo json_encode(array("status" => "success"));
    } else {
        echo json_encode(array("status" => "failure"));
    }
    }
    return $count;
}

function deleteData($table, $where, $json = true)
{
    global $con;
    $stmt = $con->prepare("DELETE FROM $table WHERE $where");
    $stmt->execute();
    $count = $stmt->rowCount();
    if ($json == true) {
        if ($count > 0) {
            echo json_encode(array("status" => "success"));
        } else {
            echo json_encode(array("status" => "failure"));
        }
    }
    return $count;
}

function imageUpload($dir,$imageRequest)
{
  global $msgError;
  $imagename  = rand(1000, 10000) . $_FILES[$imageRequest]['name'];
  $imagetmp   = $_FILES[$imageRequest]['tmp_name'];
  $imagesize  = $_FILES[$imageRequest]['size'];
  $allowExt   = array("jpg", "png", "gif", "mp3", "pdf");
  $strToArray = explode(".", $imagename);
  $ext        = end($strToArray);
  $ext        = strtolower($ext);

  if (!empty($imagename) && !in_array($ext, $allowExt)) {
    $msgError = "EXT";
  }
  if ($imagesize > 2 * MB) {
    $msgError = "size";
  }
  if (empty($msgError)) {
    move_uploaded_file($imagetmp,  $dir . "/" . $imagename);
    return $imagename;
  } else {
    return "fail";
  }
}



function deleteFile($dir, $imagename)
{
    if (file_exists($dir . "/" . $imagename)) {
        unlink($dir . "/" . $imagename);
    }
}

function checkAuthenticate()
{
    if (isset($_SERVER['PHP_AUTH_USER'])  && isset($_SERVER['PHP_AUTH_PW'])) {
        if ($_SERVER['PHP_AUTH_USER'] != "wael" ||  $_SERVER['PHP_AUTH_PW'] != "wael12345") {
            header('WWW-Authenticate: Basic realm="My Realm"');
            header('HTTP/1.0 401 Unauthorized');
            echo 'Page Not Found';
            exit;
        }
    } else {
        exit;
    }

    // End 

}

function printFailure($message = 'none'){
    echo json_encode(array("status" => "failure"  , "message"  => $message));
}

function printSuccess($message = 'none'){
    echo json_encode(array("status" => "success"  , "message"  => $message));
}

function result($count){
    if($count > 0){
        printSuccess();
    }else{
        printFailure();
    }
}

function sendEmail($to, $title, $body)
{
    $header = "From: support@waelabohamza.com " . "\n" . "CC: waeleagle1243@gmail.com";
    mail($to, $title, $body, $header);
}


function sendGCM($title, $message, $topic, $pageid, $pagename)
{


    
    //$url = 'https://fcm.googleapis.com/fcm/send';

    //Project ID ecommerce-app-e2a55
    $url = 'https://fcm.googleapis.com/v1/projects/ecommerce-app-e2a55/messages:send';


    $fields = array(
        "to" => '/topics/' . $topic,
        'priority' => 'high',
        'content_available' => true,

        'notification' => array(
            "body" =>  $message,
            "title" =>  $title,
            "click_action" => "FLUTTER_NOTIFICATION_CLICK",
            "sound" => "default"

        ),
        'data' => array(
            "pageid" => $pageid,
            "pagename" => $pagename
        )

    );


    $fields = json_encode($fields);
    $headers = array(
        'Authorization: key=' . "",
        'Content-Type: application/json'
    );

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, $fields);

    $result = curl_exec($ch);
    return $result;
    curl_close($ch);
}


function insertNotify($title, $body, $userid, $topic, $pageid, $pagename)
{
    global $con;
    $stmt  = $con->prepare("INSERT INTO `notifications`(  `notification_title`, `notification_body`, `notification_userid`) VALUES (? , ? , ?)");
    $stmt->execute(array($title, $body, $userid));
    //sendGCM($title,  $body, $topic, $pageid, $pagename);
    sendFCMNotification($title, $body, $topic, $pageid,$pagename);
    $count = $stmt->rowCount();
    return $count;
}



// 1️⃣ Service Account as PHP array
$serviceAccount = [
    "type" => "service_account",
    "project_id" => "ecommerce-app-e2a55",
    "private_key_id" => "bdd51ccd3197391ba47db440e9146461ca9f75be",
    "private_key" => "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDA/o3wori+AF/y\nwU4JPmxbeu8Uws9pdCcVAUecW1IiPENT5J/IlumGPRY5CMGTzx2fGzKU7JG+xDo3\nqG5R+AhgJ23qMMyoPi6Ep8ZgSXYyAc/oWFjv5junZMyg/xZt6CnlqlBY24jjUx56\nyfWxxBJlNkCsQljXF6Uc2Tu6IBvry2kDqIbx4mPfpHtplRN3ByimBLShM44Xh0/Y\nMcRgK+mueUkzKrREXMVK7OL+mebcXQAgcYPeRiAon16v+tcdWVO1bIdt24x9FEuI\nYKEvrwHztCd3lQTNNR+RCjIaZzk4LDFC08fUsQ/oFiDSK4ywRN/NoUL00A9unB6W\nShpPskK/AgMBAAECggEABaXthYNdoMHmDPa3T/HxveOlJ5hj9ZQeqLC25c6OYs4c\nslHYk0hHYVRcWCL3d1nyZfunyU/7G/gmNAbL4748kIPW5amz86COP/ehCKRdvyzq\nZsRfJfY4/LcoffW5NFI9F6maXF9gbDa8h59tf1xbpXanAeOXMgRRIr0A0HusFYR7\ncpMXEBI2Cw2Lt+2QhDk+XT1wVTYj0po2y4pCaLwzvAx6+7lzL0AwRIZg4I3hvC7R\noD9t2ZdmpX/D+03x6tDoBeeqrSeU06VZ1lJRWw0y0HxerESt+/yv8KJH6IBxoKgn\nXqYNbTGLipt6FyObEst9VRBd4wrE3FsheV/tVvV24QKBgQDoBM8YkrQnnRp2oUeV\n45+tCveZGa1jmCmj4D+5qTKJWoIVzn1LvtwVhf6zlCJ43eJv0l2NNEn9Pn0ilhfs\nflP5Q/vxcUUMrS98uGnismr5wysgkLaWKP+gtjSjFM6g56zQlYRXz7cIJ7TEZWi8\nag9yC/kZXBVE/s/lqH6duq3BVwKBgQDU8SnUdOZpeMil0gInHS4C4dFechr7ruCO\nGoHujYQf9fjufoNga2z/OTtpfEAiLFG/JRg4uucEGIbxNrnpL1P9cCV/L86PZeSc\nIvaFLi0XturXTO2dRI2Y1szxr9wdX3nErJYq+zyrGfAVVdgkCprZy5Lyav6bkjwY\nS04xuCWg2QKBgQCLgSC4SLUzwF2CCLUPJb8Df72h+3Nql7opw5LtYhN1zMq8q9xg\nZ9DSzC958E7N17PnwlfnqBH4x9Lbsd2On+KD1OGuqYl39sW/uu5HlTmHFVdgDEMM\nhHg3PHbnu4IF82bQP6ZEWitWJvGkyMixyR+iVhqfqeNMCd4c2zPOSMlinwKBgQCW\nHaFIhlS8vApvY5pi6p46J+nKdBRzo3foleVNP/SJ94RS1VtWiMThM/6fQZmQvb+v\nSb5Gl/QuHgBbYiIzskq6munEPPaYftNoAvnZL5FYa3oo57GHMgHEYoE+TKSXDGyy\napy+ljjRwkpPMCJcXiGGMo5YWXc+QxwcYFIymMfmGQKBgQCiJx+L3qwfkiibBl+Q\nOIxLsJOSFV39GfyWoIG9wAhfSFo6StU5Z+L8Q/05Noqg5SuyaTvqR9SnMiw/c5le\n5W9y5+EmO/Tb66nPrfQ+jEE3/bwp5MkiyEFLYalp2FFQ0BepatR7B00XQRNCA6kJ\nLDuUJ30dCPQjT3TMT1fYqxMtdg==\n-----END PRIVATE KEY-----\n",
    "client_email" =>  "firebase-adminsdk-fbsvc@ecommerce-app-e2a55.iam.gserviceaccount.com",
    "client_id" => "111963873788813173218",
    "auth_uri" => "https://accounts.google.com/o/oauth2/auth",
    "token_uri" => "https://oauth2.googleapis.com/token",
    "auth_provider_x509_cert_url" => "https://www.googleapis.com/oauth2/v1/certs",
    "client_x509_cert_url" => "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40ecommerce-app-e2a55.iam.gserviceaccount.com",
    "universe_domain" => "googleapis.com"
];

/**
 * 2️⃣ Get Cached Access Token (valid ~1 hour)
 */
function getAccessToken($serviceAccount)
{
    $cacheFile = __DIR__ . '/fcm_token_cache.json';

    // Read cached token if exists and not expired
    if (file_exists($cacheFile)) {
        $cache = json_decode(file_get_contents($cacheFile), true);
        if ($cache && isset($cache['token'], $cache['expires']) && $cache['expires'] > time()) {
            return $cache['token'];
        }
    }

    // Generate new token
    $jwtHeader = base64_encode(json_encode(['alg' => 'RS256', 'typ' => 'JWT']));
    $privateKey = $serviceAccount['private_key'];
    $clientEmail = $serviceAccount['client_email'];

    $now = time();
    $expires = $now + 3600; // 1 hour

    $jwtClaim = base64_encode(json_encode([
        "iss" => $clientEmail,
        "scope" => "https://www.googleapis.com/auth/firebase.messaging",
        "aud" => "https://oauth2.googleapis.com/token",
        "iat" => $now,
        "exp" => $expires
    ]));

    $jwt = $jwtHeader . '.' . $jwtClaim;

    // Sign JWT
    openssl_sign($jwt, $signature, $privateKey, 'sha256WithRSAEncryption');
    $jwtSigned = $jwt . '.' . rtrim(strtr(base64_encode($signature), '+/', '-_'), '=');

    // Request access token
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, "https://oauth2.googleapis.com/token");
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query([
        "grant_type" => "urn:ietf:params:oauth:grant-type:jwt-bearer",
        "assertion" => $jwtSigned
    ]));
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    $response = json_decode(curl_exec($ch), true);
    curl_close($ch);

    $token = $response['access_token'] ?? null;
    if ($token) {
        // Cache the token
        file_put_contents($cacheFile, json_encode([
            'token' => $token,
            'expires' => time() + 3500 // slightly less than 1 hour
        ]));
    }

    return $token;
}

//not cash
function getAccessTokenFromArray($serviceAccount)
{
    $jwtHeader = base64_encode(json_encode(['alg' => 'RS256', 'typ' => 'JWT']));

    $privateKey = $serviceAccount['private_key'];
    $clientEmail = $serviceAccount['client_email'];

    $now = time();
    $expires = $now + 3600; // 1 hour

    // JWT Claim Set
    $jwtClaim = base64_encode(json_encode([
        "iss" => $clientEmail,
        "scope" => "https://www.googleapis.com/auth/firebase.messaging",
        "aud" => "https://oauth2.googleapis.com/token",
        "iat" => $now,
        "exp" => $expires
    ]));

    $jwt = $jwtHeader . '.' . $jwtClaim;

    // Sign JWT with private key
    openssl_sign($jwt, $signature, $privateKey, 'sha256WithRSAEncryption');
    $jwtSigned = $jwt . '.' . rtrim(strtr(base64_encode($signature), '+/', '-_'), '=');

    // Get Access Token from Google OAuth
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, "https://oauth2.googleapis.com/token");
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query([
        "grant_type" => "urn:ietf:params:oauth:grant-type:jwt-bearer",
        "assertion" => $jwtSigned
    ]));
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

    $response = json_decode(curl_exec($ch), true);
    curl_close($ch);

    return $response['access_token'] ?? null;
}


/**
 * 3️⃣ Send Push Notification using HTTP v1
 */
function sendFCMNotification($title, $message, $topic, $pageid, $pagename)
{
    $serviceAccount = [
    "type" => "service_account",
    "project_id" => "ecommerce-app-e2a55",
    "private_key_id" => "bdd51ccd3197391ba47db440e9146461ca9f75be",
    "private_key" => "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDA/o3wori+AF/y\nwU4JPmxbeu8Uws9pdCcVAUecW1IiPENT5J/IlumGPRY5CMGTzx2fGzKU7JG+xDo3\nqG5R+AhgJ23qMMyoPi6Ep8ZgSXYyAc/oWFjv5junZMyg/xZt6CnlqlBY24jjUx56\nyfWxxBJlNkCsQljXF6Uc2Tu6IBvry2kDqIbx4mPfpHtplRN3ByimBLShM44Xh0/Y\nMcRgK+mueUkzKrREXMVK7OL+mebcXQAgcYPeRiAon16v+tcdWVO1bIdt24x9FEuI\nYKEvrwHztCd3lQTNNR+RCjIaZzk4LDFC08fUsQ/oFiDSK4ywRN/NoUL00A9unB6W\nShpPskK/AgMBAAECggEABaXthYNdoMHmDPa3T/HxveOlJ5hj9ZQeqLC25c6OYs4c\nslHYk0hHYVRcWCL3d1nyZfunyU/7G/gmNAbL4748kIPW5amz86COP/ehCKRdvyzq\nZsRfJfY4/LcoffW5NFI9F6maXF9gbDa8h59tf1xbpXanAeOXMgRRIr0A0HusFYR7\ncpMXEBI2Cw2Lt+2QhDk+XT1wVTYj0po2y4pCaLwzvAx6+7lzL0AwRIZg4I3hvC7R\noD9t2ZdmpX/D+03x6tDoBeeqrSeU06VZ1lJRWw0y0HxerESt+/yv8KJH6IBxoKgn\nXqYNbTGLipt6FyObEst9VRBd4wrE3FsheV/tVvV24QKBgQDoBM8YkrQnnRp2oUeV\n45+tCveZGa1jmCmj4D+5qTKJWoIVzn1LvtwVhf6zlCJ43eJv0l2NNEn9Pn0ilhfs\nflP5Q/vxcUUMrS98uGnismr5wysgkLaWKP+gtjSjFM6g56zQlYRXz7cIJ7TEZWi8\nag9yC/kZXBVE/s/lqH6duq3BVwKBgQDU8SnUdOZpeMil0gInHS4C4dFechr7ruCO\nGoHujYQf9fjufoNga2z/OTtpfEAiLFG/JRg4uucEGIbxNrnpL1P9cCV/L86PZeSc\nIvaFLi0XturXTO2dRI2Y1szxr9wdX3nErJYq+zyrGfAVVdgkCprZy5Lyav6bkjwY\nS04xuCWg2QKBgQCLgSC4SLUzwF2CCLUPJb8Df72h+3Nql7opw5LtYhN1zMq8q9xg\nZ9DSzC958E7N17PnwlfnqBH4x9Lbsd2On+KD1OGuqYl39sW/uu5HlTmHFVdgDEMM\nhHg3PHbnu4IF82bQP6ZEWitWJvGkyMixyR+iVhqfqeNMCd4c2zPOSMlinwKBgQCW\nHaFIhlS8vApvY5pi6p46J+nKdBRzo3foleVNP/SJ94RS1VtWiMThM/6fQZmQvb+v\nSb5Gl/QuHgBbYiIzskq6munEPPaYftNoAvnZL5FYa3oo57GHMgHEYoE+TKSXDGyy\napy+ljjRwkpPMCJcXiGGMo5YWXc+QxwcYFIymMfmGQKBgQCiJx+L3qwfkiibBl+Q\nOIxLsJOSFV39GfyWoIG9wAhfSFo6StU5Z+L8Q/05Noqg5SuyaTvqR9SnMiw/c5le\n5W9y5+EmO/Tb66nPrfQ+jEE3/bwp5MkiyEFLYalp2FFQ0BepatR7B00XQRNCA6kJ\nLDuUJ30dCPQjT3TMT1fYqxMtdg==\n-----END PRIVATE KEY-----\n",
    "client_email" =>  "firebase-adminsdk-fbsvc@ecommerce-app-e2a55.iam.gserviceaccount.com",
    "client_id" => "111963873788813173218",
    "auth_uri" => "https://accounts.google.com/o/oauth2/auth",
    "token_uri" => "https://oauth2.googleapis.com/token",
    "auth_provider_x509_cert_url" => "https://www.googleapis.com/oauth2/v1/certs",
    "client_x509_cert_url" => "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40ecommerce-app-e2a55.iam.gserviceaccount.com",
    "universe_domain" => "googleapis.com"
];
    $accessToken = getAccessTokenFromArray($serviceAccount);
    if (!$accessToken) {
        return json_encode(["error" => "Unable to get access token"]);
    }

    //$projectId = $serviceAccount['project_id'];
    $url = "https://fcm.googleapis.com/v1/projects/ecommerce-app-e2a55/messages:send";

    $fields = [
        "message" => [
            "topic" => $topic,
            //'priority' => 'high',
            //'content_available' => true,
            "notification" => [
                "title" => $title,
                "body"  => $message,
                //"click_action" => "FLUTTER_NOTIFICATION_CLICK",
                //"sound" => "default"
            ],
            "data" => [
                "pageid" => $pageid,
                "pagename" => $pagename
            ]
        ]
    ];

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, [
        "Authorization: Bearer $accessToken",
        "Content-Type: application/json"
    ]);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($fields));

    $result = curl_exec($ch);
    curl_close($ch);

    return $result;
}

// 4️⃣ Example usage
//echo sendFCMNotification("Hello!", "This is a test message", "news", 123, "news_page");

