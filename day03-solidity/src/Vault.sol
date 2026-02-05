// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract Vault is ReentrancyGuard, Ownable {
    using SafeERC20 for IERC20;

    IERC20 public immutable ASSET;
    uint256 public totalShares;
    mapping(address => uint256) public sharesOf;

    event Deposit(address indexed user, uint256 assets, uint256 shares);
    event Withdraw(address indexed user, uint256 assets, uint256 shares);

    error ZeroAmount();
    error ZeroShares();
    error InsufficientShares();

    constructor(IERC20 _asset) Ownable(msg.sender) {
        ASSET = _asset;
    }

    

    function _convertToShares(uint256 assets)
        internal
        view
        returns (uint256)
    {
        uint256 vaultBalance = ASSET.balanceOf(address(this));

        if (totalShares == 0 || vaultBalance == 0) {
            return assets;
        }

        return (assets * totalShares) / vaultBalance;
    }

    function _convertToAssets(uint256 shares)
        internal
        view
        returns (uint256)
    {
        uint256 vaultBalance = ASSET.balanceOf(address(this));

        if (totalShares == 0 || vaultBalance == 0) {
            return 0;
        }

        return (shares * vaultBalance) / totalShares;
    }

   

    function deposit(uint256 assets)
        external
        nonReentrant
        returns (uint256 shares)
    {
        if (!(assets > 0)) revert ZeroAmount();

        shares = _convertToShares(assets);
        if (!(shares > 0)) revert ZeroShares();

        sharesOf[msg.sender] += shares;
        totalShares += shares;

        ASSET.safeTransferFrom(msg.sender, address(this), assets);

        emit Deposit(msg.sender, assets, shares);
    }

   

    function _withdraw(address user, uint256 shares)
        internal
        returns (uint256 assets)
    {
        if (!(shares > 0)) revert ZeroShares();
        if (sharesOf[user] < shares) revert InsufficientShares();

        assets = _convertToAssets(shares);
        if (!(assets > 0)) revert ZeroAmount();

        sharesOf[user] -= shares;
        totalShares -= shares;

        ASSET.safeTransfer(user, assets);

        emit Withdraw(user, assets, shares);
    }

    function withdraw(uint256 shares)
        public
        nonReentrant
        returns (uint256 assets)
    {
        assets = _withdraw(msg.sender, shares);
    }

    function withdrawAll()
        public
        returns (uint256 assets)
    {
        assets = _withdraw(msg.sender, sharesOf[msg.sender]);
    }


    function previewDeposit(uint256 assets)
        external
        view
        returns (uint256 shares)
    {
        shares = _convertToShares(assets);
    }

    function previewWithdraw(uint256 shares)
        external
        view
        returns (uint256 assets)
    {
        assets = _convertToAssets(shares);
    }
}
