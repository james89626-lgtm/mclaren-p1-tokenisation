// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract SportsCarToken is ERC20, Ownable {

    uint256 public carValuationUSD;

    event ValuationUpdated(uint256 oldValuation, uint256 newValuation);
    event TokensRedeemed(address indexed holder, uint256 amount);

    constructor(
        string memory _tokenName,
        string memory _tokenSymbol,
        uint256 _carValuationUSD,
        uint256 _totalSupply
    ) ERC20(_tokenName, _tokenSymbol) Ownable(msg.sender) {
        carValuationUSD = _carValuationUSD;
        _mint(msg.sender, _totalSupply * 10 ** decimals());
    }

    // Owner updates valuation after appraisal
    function updateValuation(uint256 _newValuation) external onlyOwner {
        emit ValuationUpdated(carValuationUSD, _newValuation);
        carValuationUSD = _newValuation;
    }

    // Holder burns their own tokens upon redemption
    function redeem(uint256 _amount) external {
        _burn(msg.sender, _amount);
        emit TokensRedeemed(msg.sender, _amount);
    }
}
