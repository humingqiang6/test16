// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract RandomPayableContract {
    address payable public owner;
    uint256 public totalBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // A payable function that allows the contract to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        totalBalance += msg.value;
    }

    // Another payable function with additional functionality
    function payAndStore(uint256 _amount) public payable returns (uint256) {
        require(msg.value >= _amount, "Insufficient payment");
        
        totalBalance += _amount;
        
        // Refund any excess amount
        if (msg.value > _amount) {
            uint256 excess = msg.value - _amount;
            payable(msg.sender).transfer(excess);
        }
        
        return totalBalance;
    }

    // Function to withdraw funds (only owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = address(this).balance;
        totalBalance = 0;
        owner.transfer(amount);
    }

    // Function to check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        totalBalance += msg.value;
    }

    // Receive function to receive Ether
    receive() external payable {
        totalBalance += msg.value;
    }
}