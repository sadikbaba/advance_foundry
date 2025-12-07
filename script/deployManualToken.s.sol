// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Script} from "forge-std/Script.sol";
import {manualErc20} from "../src/manualErc20.sol";

contract manualDeploy is Script {
    uint256 initialSupply = 100000 ether;

    function run() public returns (manualErc20) {
        vm.startBroadcast();
        manualErc20 mnErc = new manualErc20(initialSupply);
        mnErc.mint(initialSupply);
        vm.stopBroadcast();

        return mnErc;
    }
}
