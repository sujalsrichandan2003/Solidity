// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

contract Bank{
    mapping(address => uint) public balances;

    function deposit() public payable{
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint amount) public{
        require(balances[msg.sender] >= amount, "Insufficient balance");
        payable(msg.sender).transfer(amount);
        balances[msg.sender] -= amount;
    } 

    function checkBalance() public view returns (uint) {
        return balances[msg.sender];
    }
}
