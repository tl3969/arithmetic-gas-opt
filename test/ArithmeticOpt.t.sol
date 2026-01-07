// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/ArithmeticOpt1.sol";

contract ArithmeticOptTest is Test {
    ArithmeticOpt1 public arithmetic;

    function setUp() public {
        arithmetic = new ArithmeticOpt1();
    }

    function testAdd() public {
        uint256 res = arithmetic.add(100, 200);
        assertEq(res, 300);
    }

    function testSubtract() public {
        uint256 res = arithmetic.subtract(300, 100);
        assertEq(res, 200);
    }

    function testFuzzAdd(uint256 a, uint256 b) public {
        if (a <= type(uint256).max - b) {
            uint256 res = arithmetic.add(a, b);
            assertEq(res, a + b);
        }
    }

    function testFuzzSubtract(uint256 a, uint256 b) public {
        if (a >= b) {
            uint256 res = arithmetic.subtract(a, b);
            assertEq(res, a - b);
        }
    }
}