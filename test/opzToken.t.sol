// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Test, console} from "forge-std/Test.sol";
import {opzToken} from "../src/OpzToken.sol";
import {deployopzToken} from "../script/deployopzToke.s.sol";

contract testOpzToken is Test {
    opzToken public OpzToken;
    deployopzToken public DeployopzToken;

    address umar = makeAddr("umar");
    address aliyu = makeAddr("aliyu");

    uint256 public constant STARTBALANCE = 100 ether;

    function setUp() external {
        DeployopzToken = new deployopzToken();
        OpzToken = DeployopzToken.run(); // means call completed token
        vm.prank(msg.sender);
        bool success = OpzToken.transfer(umar, STARTBALANCE);
        require(success, "tx failed");
    }

    function testBalance() external view {
        assertEq(STARTBALANCE, OpzToken.balanceOf(umar));
    }

    function testAllowance() public {
        uint256 initAllowance = 10 ether;
        vm.prank(umar);
        OpzToken.approve(aliyu, initAllowance);

        OpzToken.allowance(umar, aliyu);

        vm.prank(aliyu);
        uint256 trnsAmount = 5;
        bool succes = OpzToken.transferFrom(umar, aliyu, trnsAmount);
        require(succes, "tx failed");

        uint256 amount = OpzToken.balanceOf(aliyu);
        console.log("TranferFrom function. amount: ", amount);

        assertEq(OpzToken.balanceOf(aliyu), trnsAmount);

        assertEq(OpzToken.balanceOf(umar), STARTBALANCE - trnsAmount);
    }
}
