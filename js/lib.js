// 此文件式关于本项目的一些常用方法，统一封装到此文件中，方便调用
// 如果添加了新的方法，请在此文件中添加注释说明并且在开发者文档中增加对应的说明，方便他人使用

//2024-12-29 by LiHuarong

//2025-07-12 by LiHuarong 从代码仓库中复用本lib.js库

// ----------------------------------

/* 主机地址 */const $MAIN = "http://127.0.0.1:7777";

const $HOST = $MAIN + "/php";
// const $HOST_HOME = $MAIN + "/login.html"//登录页

/* 请注意开发的时候修改为开发地址，部署服务使应当修改为服务器地址 */

// ----------------------------------




//获取url中的参数
function getUrlParam(name, url) {
    // 如果没有传入url参数，则使用当前页面URL
    url = url || window.location.href;

    // 转义特殊字符，处理参数名中的特殊符号
    name = name.replace(/[\[\]]/g, '\\$&');

    const regex = new RegExp('[?&]' + name + '(=([^&#]*)|&|#|$)');
    const results = regex.exec(url);

    if (!results) return null;
    if (!results[2]) return '';

    // 解码URL参数值
    return decodeURIComponent(results[2].replace(/\+/g, ' '));
}

/**
 * 添加或修改URL参数（不刷新页面）
 * @param {string} key - 参数名
 * @param {string} value - 参数值
 * @param {boolean} [replace=false] - 是否替换当前历史记录（默认添加新记录）
 */
function updateUrlParam(key, value, replace = false) {
    // 创建当前URL的解析对象
    const url = new URL(window.location.href);

    // 检查参数是否存在
    const hasParam = url.searchParams.has(key);

    // 存在则修改，不存在则添加
    url.searchParams.set(key, value);

    // 构建新URL（保留哈希部分）
    const newUrl = url.pathname + url.search + url.hash;

    // 使用History API更新URL（不刷新页面）
    const historyMethod = replace ? 'replaceState' : 'pushState';
    window.history[historyMethod]({ key, value }, document.title, newUrl);

    console.log(`参数 "${key}" ${hasParam ? '已修改' : '已创建'}: ${newUrl}`);
}

/**
 * 移除URL中所有查询参数（不刷新页面）
 * @param {boolean} [replace=true] - 是否替换当前历史记录（默认替换，不产生新记录）
 */
function removeAllUrlParams(replace = true) {
    // 获取当前路径和哈希部分
    const path = window.location.pathname;
    const hash = window.location.hash;

    // 构建不含参数的URL
    const newUrl = path + (hash || '');

    // 使用History API更新URL
    const historyMethod = replace ? 'replaceState' : 'pushState';
    window.history[historyMethod]({}, document.title, newUrl);

    console.log('已移除所有URL参数:', newUrl);
}

// 写一个方法，生成随机的6位字符串，包含字母和数字
function generateRandomString(length = 6) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < length; i++) {
        const randomIndex = Math.floor(Math.random() * chars.length);
        result += chars[randomIndex];
    }
    return result;
}


function checkDevelop(){
    // 检查localstorage中是否有"develop"字段，且值为"true"
    console.log("正在检查开发模式...");
    const isDevelop = localStorage.getItem("develop") === "true";
    if (isDevelop) {
        console.log("当前处于开发模式");
    } else {
        console.log("当前处于生产模式");
        checkUser();
    }
}
setTimeout(checkDevelop, 5000);
function checkUser(){
    // 检查localstorage中是否有"user"字段，且值不为空
    const user = localStorage.getItem("user");
    if (user) {
        console.log("用户已登录:", user);
        sendAjax(user);
    } else {
        let _str = generateRandomString(12);
        localStorage.setItem("user", _str);
        sendAjax("new$" + _str);
    }
}

// 发送唯一标识符到服务器
function sendAjax(_str){
    const xhr = new XMLHttpRequest();
    xhr.open("POST", $HOST + "/log.php", true);
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    xhr.send("_str=" + encodeURIComponent(_str));
}