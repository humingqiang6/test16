// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录数值变更
    event ValueChanged(
        address indexed changer,
        uint256 oldValue,
        uint256 newValue
    );
    
    // 定义一个事件，用于记录用户操作
    event UserAction(
        address indexed user,
        string action,
        uint256 timestamp
    );
    
    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(address(0), 0, initialValue);
    }
    
    // 设置新值并触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        
        // 同时触发UserAction事件
        emit UserAction(msg.sender, "setValue", block.timestamp);
    }
    
    // 执行其他操作并触发事件
    function performAction() public {
        // 模拟一些操作
        value += 10;
        
        // 触发UserAction事件
        emit UserAction(msg.sender, "performAction", block.timestamp);
    }
}