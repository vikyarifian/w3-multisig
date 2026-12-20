// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {MultiSigWallet} from "../src/MultiSigWallet.sol";

contract Deploy is Script {
    function run() external returns (MultiSigWallet wallet) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        // Workaround for forge script limitation on parsing address arrays from env vars: read individual owner addresses
        address owner1 = vm.envOr("OWNER1", address(0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266));
        address owner2 = vm.envOr("OWNER2", address(0x70997970C51812dc3A010C7d01b50e0d17dc79C8));
        address owner3 = vm.envOr("OWNER3", address(0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC));

        address[] memory owners = new address[](3);
        owners[0] = owner1;
        owners[1] = owner2;
        owners[2] = owner3;

        uint256 requiredConfirmations = vm.envOr("REQUIRED_CONFIRMATIONS", uint256(2));

        vm.startBroadcast(deployerPrivateKey);
        wallet = new MultiSigWallet(owners, requiredConfirmations);
        vm.stopBroadcast();

        console.log("MultiSigWallet deployed to:", address(wallet));
    }
}
