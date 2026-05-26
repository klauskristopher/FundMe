-include .env

build:;forge build

deploy-sepolia:
	forge script script/deployFundMe.s.sol:DeployFundMe --rpc-url $(SEPOLIAURL) --private-key $(PRIVATEKEY) --broadcast --verify -vvvv