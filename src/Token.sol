// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

import "../lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import "forge-std/console2.sol";

contract Token is ERC721 {

    uint256 public mintCostGwei;
    uint256 public totalSupply;
    uint256 public numMinted;
    uint256 public nextTokenID;

    constructor(
        address _admin,
        uint256 _totalSupply,
        uint256 _mintCostGwei,
        string memory _name,
        string memory _symbol
    ) ERC721(_name, _symbol) {
        admin = _admin;
        totalSupply = _totalSupply;
        mintCostGwei = _mintCostGwei;
    }

    function mint() external payable {
        require(numMinted <= totalSupply, "Sold out");
        require(msg.value == mintCostGwei * 1e9, "Invalid mint fee");

        nextTokenID++;
        _safeMint(msg.sender, nextTokenID);

        numMinted++;
    }

    address public admin;

    modifier onlyAdmin() {
        require(msg.sender == admin, "Caller is not the admin");
        _;
    }

    function claimFunds() external {
        uint256 amount = address(this).balance;
        payable(msg.sender).transfer(amount);
    }
}
