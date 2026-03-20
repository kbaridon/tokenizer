// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract kbaridon42 is ERC20, Ownable {

    constructor() ERC20("kbaridon42", "KB42") Ownable(msg.sender) {
        // Mint 100 KB42 to the deployer (100 * 10^2 = 10000 units)
        _mint(msg.sender, 100 * (10 ** uint256(decimals())));
    }

    // Using 2 decimals instead of 16.
    function decimals() public pure override returns (uint8) {
        return 2;
    }

    // Returns total KB42 supply (internal units)
    function totalSupply() public view override returns (uint256) {
        return super.totalSupply();
    }

    // Returns KB42 balance of `account` (internal units)
    function balanceOf(address account) public view override returns (uint256) {
        return super.balanceOf(account);
    }

    // Transfer {amount} KB42 from caller to {user}
    function transfer(address to, uint256 amount) public override returns (bool) {
        return super.transfer(to, amount);
    }

    // How much KB42 {spender} is still allowed to take from {owner}
    function allowance(address owner, address spender) public view override returns (uint256) {
        return super.allowance(owner, spender);
    }

    // Approve {spender} to use up to {amount} KB42 from caller's balance
    function approve(address spender, uint256 amount) public override returns (bool) {
        return super.approve(spender, amount);
    }

    // Transfer {amount} KB42 from `from` to {user} (requires prior approval)
    function transferFrom(address from, address to, uint256 amount) public override returns (bool) {
        return super.transferFrom(from, to, amount);
    }

    // Burn {amount} KB42 from the caller's balance (destroys tokens)
    function burn(uint256 amount) public {
        _burn(msg.sender, amount);
    }

    // Mint {amount} KB42 to 
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
