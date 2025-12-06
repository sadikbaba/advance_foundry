// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract manualErc20 {
    string name;
    uint256 private decimal;
    mapping(address => uint256) private _sbalances;

    function _name() public view returns (string memory) {
        return name;
    }

    function _decimal() public view returns (uint256) {
        return decimal;
    }

    function balanceOf(address addr) public view returns (uint256) {
        return _sbalances[addr];
    }

    function transfer(address _to, uint256 _amount) public returns (bool) {
        require(_to != address(0), "invalid address");
        require(_sbalances[msg.sender] >= _amount, "insufficient amount");
        _sbalances[msg.sender] -= _amount;
        _sbalances[_to] += _amount;

        return true;
    }
}
