// SPDX-Licence-Identifier: MIT

pragma solidity ^0.8.30;

contract MyToken {
    // Define variables
    string public name = "MyToken";
    string public symbol = "ITT";
    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;

    // Constructor function
    constructor(uint256 initialSupply) {
        totalSupply = initialSupply;
        balanceOf[msg.sender] = initialSupply;
    }

    // Transfer function
    function transfer(address toWhom, uint256 value) public returns (bool success) {
        require(balanceOf[msg.sender] >= value, "Insuficient tokens");
        balanceOf[msg.sender] -= value;
        balanceOf[toWhom] += value;
        return true;
    }
}