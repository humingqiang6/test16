// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RandomContract_8947 {
    address payable public owner;

    constructor() {
        owner = payable(msg.sender);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    function withdraw() public onlyOwner {
        owner.transfer(address(this).balance);
    }

    function () external payable {
        // Fallback function to receive Ether
    }
}