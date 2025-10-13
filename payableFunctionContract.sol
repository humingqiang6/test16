// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract payableFunctionContract {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    function withdrawFunds() public {
        require(msg.sender == owner, "Only the owner can withdraw");
        owner.transfer(address(this).balance);
    }

    // A payable function that accepts Ether
    function fundContract() public payable {
        // The function body can be empty to just accept funds
        // Or you can add logic here if needed
    }

    // Function to check the balance of the contract
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}