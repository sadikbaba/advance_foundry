// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {ERC20} from "@openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

contract opzToken is ERC20 {
    constructor(uint256 initSupply) ERC20("SADIK", "SDK") {
        _mint(msg.sender, initSupply);
    }
}
