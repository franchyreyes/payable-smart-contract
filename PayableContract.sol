// Licencia
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

// Version
pragma solidity 0.8.24;

contract PayableContract is ReentrancyGuard{

    address private owner;

    constructor(){
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "No eres el dueno");
        _;
    }

    function sendEther() public payable{}

    function withdrawEther(uint256 _amount) public onlyOwner nonReentrant {
        // recipient + call + valor ether + datos
        (bool success,) = msg.sender.call{value: _amount}("");
        require(success, "Transfer fail");
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}