// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Arithmetic {
    uint256 public result;

    function add(uint256 a, uint256 b) external {
        result = a + b;
    }

    function subtract(uint256 a, uint256 b) external {
        require(a >= b, "Underflow");
        result = a - b;
    }
}