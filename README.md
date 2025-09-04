# Fiat24 Solidity Demo

本仓库包含两个基础的 Solidity 智能合约，用于演示 **代币发行** 和 **质押奖励** 的基本逻辑。  
适合学习 Solidity、展示作品集,或者作为进一步开发 DeFi 应用的起点。

---

## 📌 合约说明

### 1. MyToken.sol
- 一个简单的 ERC20 风格代币合约
- 功能：
  - `transfer` 转账
  - `approve` 授权
  - `transferFrom` 代理转账
- 部署时需要传入初始发行量（例如 `1000000`）

### 2. StakingDemo.sol
- 用户可以质押 `MyToken` 获取奖励
- 奖励规则：年化 10%（演示用）
- 函数：
  - `stake(amount)` 质押代币
  - `withdraw()` 取回本金 + 奖励

---

## 🚀 部署与测试步骤

你可以使用 [Remix IDE](https://remix.ethereum.org/) 进行快速部署：

1. 打开 Remix,新建 `MyToken.sol` 文件，复制代码并编译。
2. 部署 `MyToken`，例如初始供应量 `1000000`。
3. 复制 `MyToken` 的地址。
4. 新建 `StakingDemo.sol` 文件，编译并部署，参数传入 `MyToken` 地址。
5. 在 `MyToken` 中调用 `approve(StakingDemo地址, 金额)` 授权质押。
6. 在 `StakingDemo` 中调用 `stake(金额)` 完成质押。
7. 等待一段时间后，调用 `withdraw()` 取回本金和奖励。

---

## 📜 LICENSE
MIT License
