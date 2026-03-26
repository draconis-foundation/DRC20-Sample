/ SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

//Success
contract dc20Token is ERC20, Ownable {
    // Hardcoded values (replace as needed)
    string name_ = "TK Token 3";
    string symbol_ = "TK3";
    address owner_ = 0xc7F999b83Af6DF9e67d0a37Ee7e900bF38b3D013;
    uint256 initialSupply = 1000000;

    constructor()
        ERC20(name_, symbol_)
        Ownable(owner_)
    {
        uint256 mintAmount = initialSupply * 10 ** decimals();
        _mint(owner_, mintAmount);
    }

    // Override `owner()` to use Ownable's storage (remove redundant `owner_`)
    function owner() public view override returns (address) {
        return Ownable.owner();
    }

    function transferOwnership(address newOwner) public override onlyOwner {
        require(newOwner != address(0), "Ownable: new owner is the zero address");
        Ownable.transferOwnership(newOwner);
    }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
