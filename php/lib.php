<?php
//引入公共函数库

//此脚本用于存放一些常用的函数，请注意注释，后期写文档好整理

//检查传入的参数是否为空或者有效
function checkParm($str)
{
    if (!isset($str) || empty($str)) {
        return false;
    } else {
        return true;
    }
}

//获取服务器配置
function getServerConfig()
{
    return json_decode(file_get_contents("./config.json"), true);
}
