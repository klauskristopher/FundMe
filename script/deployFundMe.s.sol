// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";
contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        // Before StartBroadcast -> not "real" Tx (actual gas is not being used)!
        HelperConfig network = new HelperConfig();
        address pricefeed = network.activeNetworkConfig();

        //address pricefeed = network.activeNetworkConfig();
        // After StartBroadcast -> real Tx (actual gas being used)!
        vm.startBroadcast();
        FundMe fundme = new FundMe(pricefeed);
        vm.stopBroadcast();
        return fundme;
    }
}
