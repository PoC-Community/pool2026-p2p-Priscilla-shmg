// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import "../src/PoolToken.sol";
import "../src/Vault.sol";

contract CounterTest is Test {
   PoolToken token;
   Vault vault;
   address owner;
   address alice;

   function setUp() public {
    owner = address(0x1);
    alice = address(0x2);
    vm.prank(owner);
    token = new PoolToken(1000);
    vm.prank(owner);
    vault = new Vault(token);
    vm.prank(owner);
    token.mint(alice, 100);
   }

   function testDeposit() public {
    vm.prank(owner);
    token.approve(address(vault), 100);
    vm.prank(owner);
    vault.deposit(100);
    assertEq(vault.sharesOf(owner), 100);
   }


   function testDepositmultipleUser() public {
    vm.prank(owner);
    token.approve(address(vault), 100);
    vm.prank(owner);
    vault.deposit(100);
    assertEq(vault.sharesOf(owner), 100);
    assertEq(vault.totalShares(), 100);

    vm.prank(alice);
    token.approve(address(vault), 100);
    vm.prank(alice);
    vault.deposit(100);
    assertEq(vault.sharesOf(alice), 100);
    assertEq(vault.totalShares(), 200);
   }
function testWithdraw() public {
    // Owner dépose 100
    vm.prank(owner);
    token.approve(address(vault), 100);
    vm.prank(owner);
    vault.deposit(100);

    // Vérifications avant withdraw
    assertEq(vault.sharesOf(owner), 100);
    assertEq(vault.totalShares(), 100);

    // Owner retire 50 shares
    vm.prank(owner);
    uint256 assets = vault.withdraw(50);

    // Vérifications après withdraw
    assertEq(assets, 50);
    assertEq(vault.sharesOf(owner), 50);
    assertEq(vault.totalShares(), 50);
}

function testWithdrawAll() public {
    // Owner dépose 100
    vm.prank(owner);
    token.approve(address(vault), 100);
    vm.prank(owner);
    vault.deposit(100);

    // Vérification avant
    assertEq(vault.sharesOf(owner), 100);
    assertEq(vault.totalShares(), 100);

    // Owner retire tout
    vm.prank(owner);
    uint256 assets = vault.withdrawAll();

    // Vérifications après withdrawAll
    assertEq(assets, 100);
    assertEq(vault.sharesOf(owner), 0);
    assertEq(vault.totalShares(), 0);
}

function testWithdrawMultipleUsers() public {
    // Owner dépose 100
    vm.prank(owner);
    token.approve(address(vault), 100);
    vm.prank(owner);
    vault.deposit(100);

    // Alice dépose 100
    vm.prank(alice);
    token.approve(address(vault), 100);
    vm.prank(alice);
    vault.deposit(100);

    // Vérifications initiales
    assertEq(vault.sharesOf(owner), 100);
    assertEq(vault.sharesOf(alice), 100);
    assertEq(vault.totalShares(), 200);

    // Owner retire tout
    vm.prank(owner);
    uint256 ownerAssets = vault.withdrawAll();

    // Vérifications après retrait owner
    assertEq(ownerAssets, 100);
    assertEq(vault.sharesOf(owner), 0);
    assertEq(vault.totalShares(), 100);

   
    assertEq(vault.sharesOf(alice), 100);
}


}
