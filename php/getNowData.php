<?php
// Write by LiHuarong , 2025.09.17
// 获取今天的所有课程
include 'db.php';
include 'lib.php';

// 1. 获取服务器配置与当前日期信息
$serverConfig = getServerConfig();
$beginDate = $serverConfig['BeginDate']; // 开学第一周周一（2025-09-01）
$today = date('Y-m-d'); // 当前日期（格式：年-月-日）
$todayWeek = date('N'); // 当前星期（1=周一，7=周日，与classtable表的_1~_7字段对应）
$targetColumn = '_' . $todayWeek; // 映射到数据库表的列名（如_1表示周一）

$beginTimestamp = strtotime($beginDate);
$todayTimestamp = strtotime($today);
$dayDiff = floor(($todayTimestamp - $beginTimestamp) / 86400); // 计算天数差
$currentWeek = floor($dayDiff / 7) + 1; // 转换为周数（开学当周为第1周）

// $today,$currentWeek

$sql = "SELECT * FROM classtable";

$all_data = array();

$result = mysqli_query($conn, $sql);
while ($row = mysqli_fetch_assoc($result)) {
    $all_data[] = $row;
}

$edit_data = array();

// 将数据删减，剩下今天的课程

for($i = 0; $i < count($all_data); $i++){
    $now_data = $all_data[$i];
    
    //没课跳过
    if($now_data[$targetColumn] == "null"){
        continue;
    }
    $edit_data[$i] = array(
        'jid' => $now_data['jid'],
        'todayWeek' => $now_data[$targetColumn],
    );
}

$ok_data = array();

for($i = 0; $i < count($edit_data); $i++){
    $now_ok_data = $edit_data[$i];
    $todayWeek_str = $now_ok_data['jid'] .  $now_ok_data['todayWeek'] . "<br>";
    echo $todayWeek_str;
}

$arr = array(
    "code" => 200,
    "msg" => "数据获取成功",
    "data" => $edit_data
);

// echo json_encode($arr);