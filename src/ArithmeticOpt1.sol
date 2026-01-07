// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ArithmeticOpt1 {
    // 移除状态变量，改为纯函数返回
    function add(uint256 a, uint256 b) external pure returns (uint256) {
        return a + b;
    }

    function subtract(uint256 a, uint256 b) external pure returns (uint256) {
        require(a >= b, "Underflow");
        return a - b;
    }
}