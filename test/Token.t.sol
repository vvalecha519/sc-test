// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";
import {TokenWallet} from "../src/TokenWallet.sol";

contract TokenTest is Test {
    Token public token;

    address admin = vm.addr(0x1234);
    address alice = vm.addr(0x3456);
    address bob = vm.addr(0x5678);

    TokenWallet public tokenWallet;

    function setUp() public {

        uint256 totalSupply = 3;
        uint256 mintCostGwei = 1 ether;
        token = new Token(admin, totalSupply, mintCostGwei, "CoolToken", "CT");

        tokenWallet = new TokenWallet(address(token), bob);
    }

    function test_mint() public {

        // alice should be able to buy a token for 1 ether
        vm.deal(alice, 1 ether);
        vm.prank(alice);
        token.mint{value: 1 ether}();

        assertEq(address(token).balance, 1 ether);
    }

    function test_claimFunds() public {

        // only admin should be able to claim
        vm.deal(address(token), 5 ether);
        vm.prank(alice);
        vm.expectRevert("Caller is not the admin");
        token.claimFunds();
        assertEq(address(token).balance, 5 ether);

        vm.prank(admin);
        token.claimFunds();
        assertEq(address(token).balance, 0 ether);
        assertEq(admin.balance, 5 ether);
    }

    function test_mintMultipleTokens() public {

        // users should be able to buy multiple tokens up to limit
        vm.deal(alice, 2 ether);
        vm.prank(alice);
        token.mint{value: 1 ether}();
        vm.prank(alice);
        token.mint{value: 1 ether}();

        // bob uses his contract wallet to mint the last token
        vm.deal(bob, 1 ether);
        vm.deal(address(tokenWallet), 10 ether);
        vm.prank(bob);
        tokenWallet.mintToken{value: 1 ether}();

        // should be maxSupply tokens minted in total
        vm.assertEq(token.numMinted(), token.totalSupply()); 
    }

}
