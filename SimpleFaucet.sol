// SPDX-License-Identifier: MIT
// © 2025 Your Name or Organization

pragma solidity ^0.8.0;


contract SimpleFaucet {
    address public owner;
    uint public dripAmount = 0.01 ether;
    uint public cooldown = 1 hours;
    bool public initialized;

    mapping(address => uint) public lastClaim;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function initialize() external {
        require(!initialized, "Already initialized");
        owner = msg.sender;
        initialized = true;
    }

    function requestFunds() external {
        require(address(this).balance >= dripAmount, "Faucet empty");
        require(block.timestamp >= lastClaim[msg.sender] + cooldown, "Wait before next drip");

        lastClaim[msg.sender] = block.timestamp;
        payable(msg.sender).transfer(dripAmount);
    }

    function setDripAmount(uint _amount) external onlyOwner {
        dripAmount = _amount;
    }

    function setCooldown(uint _cooldown) external onlyOwner {
        cooldown = _cooldown;
    }

    function withdrawAll() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
