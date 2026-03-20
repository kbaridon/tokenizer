How does the token work ?
--> ERC20 already provides many native functions, allowing the token to be self-suficicient and secure. We deploy the token to a blockchain, and then, we can use it no matter where we are.
Everything in the blockchain is public, so everyone can see what you do.
Private companies (or users) secure the network by verifying all transactions.
In exchange, they get ETH.


What can we do with the token ?
--> When creating the token, 100 KB42 are given to the adress that deploys the contract.
--> You can then use every features of ERC20:
	totalSupply:  Show the total number of KB42 in circulation (internal units, divide by 100 to get KB42).
	balanceOf:    Show how much KB42 {user} currently owns.
	transfer:     Transfer KB42 from the connected account to {user}. (no approval needed)
	allowance:    Show how much KB42 {spender} can still use from {owner}. (after approval)
	approve:      Approve {spender} to take {amount} KB42 from the connected account.
	transferFrom: Transfer {amount} KB42 from {owner} to {spender} (requires prior approval).
	decimals:     Returns 2 — meaning 1 KB42 = 100 internal units (amounts shown as 1.xx KB42).
	name:         Show the name of the token.
	symbol:       Show the ticker of the token.
--> Custom functions:
	burn(amount):        Destroy {amount} internal units from your own balance (e.g. burn(150) = burn 1.50 KB42).
	mint(to, amount):    Generate {amount} internal units to address {to}. Only the contract owner can call this.
--> In a way, it's almost like a real money, but no one see value in it...


How to deploy the token ?

=== OPTION A — Hardhat (recommended, automated) ===

Requirements: Node.js installed, MetaMask configured on Fuji testnet (see below).

1. Copy the env template and add your MetaMask private key:
	cp .env.example .env
	--> Open .env and replace "your_private_key_here" with your actual key.
	    To export it: MetaMask > click your account name > ... (3 dots) > Account details > Export private key

2. Do "make"


=== OPTION B — Remix IDE (manual, no install needed) ===

1. Metamask
--> Download Metamask: https://metamask.io/download
    Login*
    Go to network: add a custom network:
		Name: Avalanche Fuji Testnet
		RPC URL: https://api.avax-test.network/ext/bc/C/rpc
		Chain ID: 43113
		Currency symbol: AVAX
		Block Explorer URL: https://subnets-test.avax.network

--> You are now on the good network and can use the blockchain.

*Login: To be able to pay, you have to own AVAX, or be a developer who made the request for testnet faucet. If you really want to test it by yourself, you can buy AVAX (Avalanche) on Metamask. If you don't want to pay: Good news, I made the request for testnet faucet ! Just let me login on my account :D


2. Remix
--> Go to https://remix.ethereum.org
	Start a blank workspace (top middle bar)
	Add kbaridon42.sol (from code/) in the workspace. Save the file.

--> On the left bar:
	Go to "Solidity Complier"
	(Make sure the compiler version is >=0.8.20)
	Compile kbaridon42.sol

	Go to "Deploy and run transactions"
	Environment: Select "Injected Provider - Metamask"
	Account: Check at least 2 accounts are available (if not: open metamask, go to account 2 and connect to remix)
	Click on "Deploy & Verify"

	Check the console: It should not print any error. Verifications may take some time though.

	In deployed Contracts, you should now have 1, you can click to expand.


3. See my token

--> Go to https://testnet.avascan.info
	On remix, copy the address of the deployed contract: paste it in avascan.
	--> You can see your token on the blockchain !


4. Use my token (Remix)

--> You can use the token by clicking on the buttons (below deployed contracts)

Blue buttons: It means executing this action will not cost any gas (fees)
Orange buttons: Executing this action will cost gas (fees)

--> Blue buttons usually give information; orange buttons allow us to do actions.
--> If a transaction costs gas, you will have to accept the MetaMask popup.


Notes on amounts
--> The token uses 2 decimal places. This means:
	1 KB42 = 100 internal units
	To transfer 1.50 KB42 → enter 150
	To burn 2.00 KB42    → enter 200
	To mint 5.00 KB42    → enter 500
--> Wallets and Avascan will display the correct human-readable value automatically.
