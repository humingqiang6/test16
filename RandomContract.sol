// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    // 定义转账事件
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 定义日志事件
    event Log(
        string message,
        address indexed sender,
        uint256 amount
    );
    
    mapping(address => uint256) public balances;
    
    constructor() {
        balances[msg.sender] = 1000;
        emit Log("Contract deployed", msg.sender, 1000);
    }
    
    function sendMoney(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发转账事件
        emit Transfer(msg.sender, to, amount);
        
        // 触发日志事件
        emit Log("Money sent", msg.sender, amount);
    }
    
    function addBalance(uint256 amount) public {
        balances[msg.sender] += amount;
        emit Log("Balance added", msg.sender, amount);
    }
}