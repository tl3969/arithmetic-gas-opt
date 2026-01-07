// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Arithmetic} from "../src/Arithmetic.sol";

contract ArithmeticTest is Test {
    Arithmetic public arithmetic;

    function setUp() public {
        arithmetic = new Arithmetic();
    }

    function testAdd() public {
        arithmetic.add(100, 200);
        assertEq(arithmetic.result(), 300);
    }

    function testSubtract() public {
        arithmetic.subtract(300, 100);
        assertEq(arithmetic.result(), 200);
    }

    function testFuzzAdd(uint256 a, uint256 b) public {
        // 避免溢出（Solidity 0.8+ 自动检查）
        if (a <= type(uint256).max - b) {
            arithmetic.add(a, b);
            assertEq(arithmetic.result(), a + b);
        }
    }

    function testFuzzSubtract(uint256 a, uint256 b) public {
        if (a >= b) {
            arithmetic.subtract(a, b);
            assertEq(arithmetic.result(), a - b);
        }
    }
}