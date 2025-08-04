// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Counter {
    uint256 public count;

    function increment() public {
        count += 1;
    }

    function decrement() public {
        require (count > 0, "Counter: cannot decrement value below zero");
        count -= 1;
    }
}
