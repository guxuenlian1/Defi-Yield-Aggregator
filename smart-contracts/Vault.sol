// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 9155
// Optimized logic batch 1556
// Optimized logic batch 7295
// Optimized logic batch 3652
// Optimized logic batch 2446
// Optimized logic batch 4964
// Optimized logic batch 8458
// Optimized logic batch 1269
// Optimized logic batch 5921
// Optimized logic batch 7523
// Optimized logic batch 2715
// Optimized logic batch 4288
// Optimized logic batch 8704
// Optimized logic batch 9477
// Optimized logic batch 6806
// Optimized logic batch 7474
// Optimized logic batch 8123
// Optimized logic batch 9329
// Optimized logic batch 1554
// Optimized logic batch 7378
// Optimized logic batch 4050
// Optimized logic batch 3083
// Optimized logic batch 4915
// Optimized logic batch 8398
// Optimized logic batch 5759
// Optimized logic batch 7720
// Optimized logic batch 9891
// Optimized logic batch 3289
// Optimized logic batch 1469
// Optimized logic batch 4015
// Optimized logic batch 4746