// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/deployFundMe.s.sol";
contract FundMeTest is Test {
    FundMe fundme;
    address USER = makeAddr("Alice");
    address RANDOMUSER = makeAddr("Klaus");
    uint256 constant STARTINGAMOUNT = 1 ether;
    uint256 constant SEND = 3000000000000000;

    function setUp() external {
        DeployFundMe deployfundme = new DeployFundMe();
        fundme = deployfundme.run();
        vm.deal(USER, STARTINGAMOUNT);
    }

    function testMiniumDollarIsFive() public {
        assertEq(fundme.MINIMUM_USD(), 5e18);
    }

    function testOwnerIsMsgSender() public {
        console.log(fundme.i_owner());
        console.log(address(this));
        assertEq(fundme.i_owner(), msg.sender);
    }
    function testGetVersion() public {
        uint256 version = fundme.getVersion();
        console.log(version);
        assertEq(version, 4);
    }
    function NotEnoughtEth() public {
        vm.expectRevert();
        fundme.fund();
    }

    function testfundupdate() public funded {
        uint256 amount = fundme.getAddressToAmountFunded(USER);
        console.log(amount);
        assertEq(amount, SEND);
    }
    function testAddrFunder() public funded {
        address funder = fundme.getFunder(0);
        assertEq(funder, USER);
    }

    function testTheOwner() public {
        address owner = fundme.i_owner();
        //console.log(USER);
        //console.log(msg.sender);
        assertEq(address(msg.sender), owner);
    }

    modifier funded() {
        vm.prank(USER);
        fundme.fund{value: SEND}();
        _;
    }
    function testOnlyOwnerCanWithdraw() public funded {
        vm.prank(USER);
        vm.expectRevert();
        fundme.withdraw();
    }

    function testWithdrawthroughOwner() public funded {
        //Arrange
        uint256 startingOwnerBalance = fundme.getOwner().balance;
        uint256 startingFundMeBalance = address(fundme).balance;

        //Act
        console.log(startingOwnerBalance);
        vm.prank(fundme.getOwner());
        fundme.withdraw();

        //Assert
        uint256 endingAmountOwner = fundme.getOwner().balance;
        uint256 endingfundmeBalance = address(fundme).balance;
        console.log(endingAmountOwner);
        //console.log(endingfundmeBalance);

        assertEq(
            startingFundMeBalance + startingOwnerBalance,
            endingAmountOwner
        );
        assertEq(endingfundmeBalance, 0);
    }
    function testAddsFundertoArray() public funded {
        console.log(fundme.getFunder(0));
        assertEq(fundme.getFunder(0), USER);
    }

    function testcheapWithdrawthroughOwner() public funded {
        //Arrange
        uint256 startingOwnerBalance = fundme.getOwner().balance;
        uint256 startingFundMeBalance = address(fundme).balance;

        //Act
        console.log(startingOwnerBalance);
        vm.prank(fundme.getOwner());
        fundme.cheaperWithdraw();

        //Assert
        uint256 endingAmountOwner = fundme.getOwner().balance;
        uint256 endingfundmeBalance = address(fundme).balance;
        //console.log(endingfundmeBalance);

        assertEq(
            startingFundMeBalance + startingOwnerBalance,
            endingAmountOwner
        );
        assertEq(endingfundmeBalance, 0);
    }
}
