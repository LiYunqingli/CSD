<?php

// 获取课程作息时间数据

include 'db.php';

$sql = "SELECT * FROM `time` ORDER BY `jid` ASC";


$data = array();
$result = $conn->query($sql);
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $data[] = $row;
    }

    $arr = array(
        "code" => 200,
        "msg" => "作息时间表获取成功",
        "data" => $data
    );
}else{
    $arr = array(
        "code" => 400,
        "msg" => "作息时间表获取失败，数据为空",
        "data" => []
    );
}

echo json_encode($arr);