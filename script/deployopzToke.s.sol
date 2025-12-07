// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Script} from "forge-std/Script.sol";
import {opzToken} from "../src/OpzToken.sol";

contract deployopzToken is Script {
    uint256 public constant INIT_SUPPLY = 1000 ether;

    function run() external returns (opzToken) {
        vm.startBroadcast();
        opzToken token = new opzToken(INIT_SUPPLY);
        bool sucess = token.transfer(address(2), 1 ether);
        require(sucess, "tx failed");
        vm.stopBroadcast();

        return token;
    }
}
