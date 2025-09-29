// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import {Test} from "forge-std/Test.sol";
import {StakingToken} from "../src/StakingToken.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract StakingTokenTest is Test {
    StakingToken public stakingToken;
    string public constant NAME = "StakingToken";
    string public constant SYMBOL = "STK";
    address randomUser_ = vm.addr(1);

    function setUp() public {
        stakingToken = new StakingToken(NAME, SYMBOL);
    }

    function testStakingMintCorrectly() public {
        vm.startPrank(randomUser_);

        uint256 amount_ = 1 ether;

        // Token balance previous mint
        uint256 balanceBefore = IERC20(address(stakingToken)).balanceOf(randomUser_);

        // Mint tokens
        stakingToken.mint(amount_);

        // Token balance after mint
        uint256 balanceAfter = IERC20(address(stakingToken)).balanceOf(randomUser_);

        // Token balance should be increased by the amount minted
        assert(balanceAfter - balanceBefore == amount_);

        vm.stopPrank();
    }
}
