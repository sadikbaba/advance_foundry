// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Test, console} from "forge-std/Test.sol";
import {manualErc20} from "../src/manualErc20.sol";
import {manualDeploy} from "../script/deployManualToken.s.sol";

contract testmanualErc is Test {
    manualErc20 public ManualErc;
    manualDeploy public ManualDeploy;

    address hamza = makeAddr("hamza");
    address ammar = makeAddr("ammar");
    address salahu = makeAddr("salahu");
    uint balance_startUp = 1000 ether;

    function setUp() external {
        ManualDeploy = new manualDeploy();
        ManualErc = ManualDeploy.run();

        vm.prank(msg.sender);
        bool succes = ManualErc.transfer(hamza, balance_startUp);
        require(succes);
    }

    function testBalanceOf() public view {
        assertEq(balance_startUp, ManualErc.balanceOf(hamza));
    }



    function testTransfer() public {
        vm.prank(hamza);
        uint amount = 100 ether;
        ManualErc.transfer(ammar, amount);
        uint checkbalance = ManualErc.balanceOf(hamza);
        console.log("balance:", checkbalance);

      
    }  
}
