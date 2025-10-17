# 偶数过滤器

这个JavaScript函数可以过滤数组中的偶数并将其保存到随机命名的文件中。

## 功能特点

- 过滤数组中的偶数
- 支持负数和零（-2, 0, 2, 4... 都是偶数）
- 自动跳过非数字元素
- 生成随机命名的JSON文件
- 支持自定义输出目录
- 自动创建不存在的输出目录

## 使用方法

### 基本用法

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 过滤数组中的偶数并保存到当前目录
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(numbers);
console.log(`文件已保存至: ${filePath}`);
```

### 指定输出目录

```javascript
// 过滤数组并将结果保存到指定目录
const numbers = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const filePath = filterEvenNumbersAndSave(numbers, './output');
console.log(`文件已保存至: ${filePath}`);
```

## 函数参数

- `array`: 要过滤的数字数组
- `outputDir` (可选): 输出目录，默认为当前目录 (`./`)

## 返回值

- 返回生成的文件路径

## 文件命名

生成的文件名格式为: `evenNumbers_[时间戳]_[随机数].json`
例如: `evenNumbers_1760676285365_1804.json`

## 示例输出

输入: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
输出文件内容:
```json
[
  2,
  4,
  6,
  8,
  10
]
```