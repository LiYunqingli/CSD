<?php
// Write by LiHuarong , 2025.09.17
// 获取今天的所有课程
include 'db.php';
include 'lib.php';

if (isset($_GET['date'])) {
    $today = $_GET['date'];
    $todayTimestamp = strtotime($today);
    $todayWeek = date('N', $todayTimestamp); // 直接使用时间戳
} else {
    $today = date('Y-m-d');
    $todayTimestamp = strtotime($today);
    $todayWeek = date('N');
}

// 1. 获取服务器配置与当前日期信息
$serverConfig = getServerConfig();
$beginDate = $serverConfig['BeginDate']; // 开学第一周周一（2025-09-01）
$targetColumn = '_' . $todayWeek;

$beginTimestamp = strtotime($beginDate);
$dayDiff = floor(($todayTimestamp - $beginTimestamp) / 86400);
$currentWeek = floor($dayDiff / 7) + 1;

$sql = "SELECT * FROM classtable";
$all_data = array();
$result = mysqli_query($conn, $sql);
while ($row = mysqli_fetch_assoc($result)) {
    $all_data[] = $row;
}


$edit_data = array();
foreach ($all_data as $row) {
    if ($row[$targetColumn] == "null") {
        continue;
    }
    $edit_data[] = array(
        'jid' => $row['jid'],
        'todayWeek' => $row[$targetColumn],
    );
}

// echo json_encode($edit_data);

$ok_data = array();
foreach ($edit_data as $data) {
    // 修正字符串解析逻辑
    $parts = explode('@', $data['todayWeek']);
    if (count($parts) < 2)
        continue;

    $weekPart = explode('◇', $parts[1]);
    if (count($weekPart) < 2)
        continue;

    $weekRange = $weekPart[1];
    if ($weekRange == "null")
        continue;

    $weekRange = explode('-', $weekRange);
    if (count($weekRange) < 2)
        continue;

    if ($currentWeek >= $weekRange[0] && $currentWeek <= $weekRange[1]) {
        $ok_data[] = $data;
    }
}

$arr = array(
    "code" => 200,
    "msg" => "数据获取成功",
    "data" => $ok_data,
    "today" => $today,
    "currentWeek" => $currentWeek,
    "todayWeek" => $todayWeek
);

echo json_encode($arr);

