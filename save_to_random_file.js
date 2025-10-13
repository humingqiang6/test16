// 导入用于过滤偶数的函数
const filterEvenNumbers = require('./filter_even.js');

// 导入用于生成随机文件名和写入文件的Node.js核心模块
const fs = require('fs');
const path = require('path');

// 定义一个函数，该函数接收一个数字数组，过滤出偶数，并保存到一个随机命名的文件中
function saveEvenNumbersToRandomFile(inputArray) {
    // 步骤1: 使用导入的函数过滤偶数
    const evenNumbers = filterEvenNumbers(inputArray);

    // 步骤2: 生成一个随机的文件名
    // 使用当前时间戳和一个随机数来创建一个唯一的名称
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 1000)}.json`;
    const filePath = path.join(__dirname, randomFileName); // __dirname 是当前脚本所在的目录

    // 步骤3: 将过滤后的偶数数组转换为JSON字符串
    const dataToWrite = JSON.stringify(evenNumbers);

    // 步骤4: 将JSON字符串写入新创建的随机命名文件中
    fs.writeFileSync(filePath, dataToWrite, 'utf8');

    console.log(`偶数已过滤并保存到文件: ${filePath}`);
    return filePath; // 返回生成的文件路径
}

// 示例用法
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const savedFilePath = saveEvenNumbersToRandomFile(sampleArray);
