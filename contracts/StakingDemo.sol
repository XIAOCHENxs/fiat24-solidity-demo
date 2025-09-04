// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IMyToken {
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    function transfer(address to, uint256 value) external returns (bool);
}

/**
 * @title StakingDemo
 * @dev 一个简单的质押合约，用户质押 MyToken 获取奖励
 */
contract StakingDemo {
    IMyToken public token;
    uint256 public rewardRate = 10; // 年化奖励比例 10%

    struct Stake {
        uint256 amount;
        uint256 timestamp;
    }

    mapping(address => Stake) public stakes;

    constructor(address _token) {
        token = IMyToken(_token);
    }

    function stake(uint256 _amount) public {
        require(_amount > 0, "Amount must be > 0");

        // 用户把代币转到合约
        token.transferFrom(msg.sender, address(this), _amount);

        // 累积更新质押
        stakes[msg.sender].amount += _amount;
        stakes[msg.sender].timestamp = block.timestamp;
    }

    function withdraw() public {
        Stake memory userStake = stakes[msg.sender];
        require(userStake.amount > 0, "No stake found");

        // 简单奖励公式（演示用，不适合生产环境）
        uint256 duration = block.timestamp - userStake.timestamp;
        uint256 reward = (userStake.amount * rewardRate * duration) / (365 days * 100);

        uint256 total = userStake.amount + reward;

        // 重置质押
        stakes[msg.sender].amount = 0;

        // 返还本金 + 奖励
        token.transfer(msg.sender, total);
    }
}
