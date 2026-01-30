// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.0;
import "forge-std/Test.sol";
import "../src/token_lock.sol";
import "../src/tokens/rama.sol";
import {console} from "forge-std/console.sol";

contract bridge_test is Test{

    rama ram;
    Token_lock bridge;
    address testAddress = 0x2966473D85A76A190697B5b9b66b769436EFE8e5;

    function setUp() public{
        ram = new rama();
        bridge = new Token_lock();
    }

    function test_lockTest() public{
        
        ram.mint(testAddress,200);
        console.log("HEY BRO.....");
        console.log(ram.balanceOf(address(testAddress)));
        assertEq(ram.balanceOf(address(testAddress)), 200);
        vm.startPrank(testAddress);
        ram.approve(address(bridge), 200 );
        assertEq(ram.allowance(testAddress, address(bridge)), 200);
        bridge.deposit(ram, 200);
        assertEq(ram.balanceOf(address(bridge)), 200);
        vm.stopPrank();
      
      
        console.log(ram.balanceOf(address(bridge)));
        vm.prank(testAddress);
        bridge.withdraw(ram, 200);
        assertEq(ram.balanceOf(testAddress), 200);
    }
}

