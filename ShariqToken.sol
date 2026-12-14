// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ShariqToken is ERC20, Ownable {
    constructor(
        string memory name_,
        string memory symbol_,
        uint256 initialSupply_,
        address creator_
    ) ERC20(name_, symbol_) Ownable(creator_) {
        require(creator_ != address(0), "Invalid creator");
        _mint(creator_, initialSupply_ * (10 ** decimals()));
    }

    function mint(address to, uint256 amount) external onlyOwner {
        require(to != address(0), "Invalid receiver");
        _mint(to, amount * (10 ** decimals()));
    }
}
