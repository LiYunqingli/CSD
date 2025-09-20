<?php

include 'db.php';
include 'lib.php';

$_str = $_POST['_str'];

// 哦安短_str是否存在$字符，存在则分割，将第一个作为增加到ua的前面(并且$拼接)，第二个作为detail
if (strpos($_str, '$') !== false) {
    $parts = explode('$', $_str, 2);
    $ua = $parts[1] . ' ' . $_SERVER['HTTP_USER_AGENT'];
}

$ua = $_SERVER['HTTP_USER_AGENT'];

$sql = "INSERT INTO `log` (_str, detail, time) VALUES ('$_str', '$ua', NOW())";

$result = $conn->query($sql);
if ($result === TRUE) {
    echo "New record created successfully";
} else {
    echo "Error: " . $sql . "<br>" . $conn->error;
}
$conn->close();