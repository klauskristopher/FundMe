// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/deployFundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interaction.sol";

contract FundMeTestIntegration is Test {
    FundMe fundme;
    address USER = makeAddr("Alice");
    uint256 constant STARTINGAMOUNT = 1 ether;
    uint256 constant SEND = 3000000000000000;

    function setUp() external {
        DeployFundMe deployfundme = new DeployFundMe();
        fundme = deployfundme.run();
        vm.deal(USER, STARTINGAMOUNT);
    }

    function testUserCanFund() external {
        FundFundMe fundFundMe = new FundFundMe();
        fundFundMe.fundFundMe(address(fundme));
        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.WithdrawFunds(address(fundme));

        assertEq(address(fundme).balance, 0);
    }
}
