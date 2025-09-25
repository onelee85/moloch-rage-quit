## 项目描述

您是一个知名 DAO 的主要贡献者，该 DAO 向该领域的建设者分发 ETH。最近有一个提案要资助一组过去记录不佳的黑客团队。您投票反对该提案，但 DAO 的大多数成员投票支持。现在您对 DAO 感到有些失望，但没有正式退出的方式。

### 挑战描述

您决定在启动下一个 DAO 时创建一个 Rage Quit（愤怒退出）功能。

Rage Quit 简单来说意味着成员可以离开 DAO 而不留下他们在金库中的份额。通过在 DAO 合约中包含 Rage Quit 机制，可以降低成为成员的门槛，因为如果 DAO 随时间改变方向，人们不会感到被锁定。DAO 的每个成员在成为成员时都会被分配一定数量的股份。这些股份将使他们有权获得 DAO 的一定比例的 ETH 持有量。

```
(成员股份 / 总股份) × DAO ETH 余额 = 成员的 ETH 份额
```

您的挑战从 `packages/foundry/MolochRageQuit.sol` 开始

## 技术栈

### 智能合约 (Foundry)

- Solidity ^0.8.20
- Foundry 开发框架
- Forge 测试框架
- OpenZeppelin Contracts

### 前端 (Next.js)

- Next.js 15
- React 19
- Wagmi v2
- Viem v2
- RainbowKit v2
- TailwindCSS v4
- DaisyUI v5

## 安装要求

开始之前，您需要安装以下工具：

- [Node (>= v20.18.3)](https://nodejs.org/en/download/)
- Yarn ([v1](https://classic.yarnpkg.com/en/docs/install/) 或 [v2+](https://yarnpkg.com/getting-started/install))
- [Git](https://git-scm.com/downloads)

## 安装步骤

```bash
# 克隆项目
git clone <repository-url>

# 进入项目目录
cd moloch-rage-quit

# 安装依赖
yarn install
```

### 启动 Foundry 开发环境

```bash
# 进入 foundry 目录
cd packages/foundry

# 编译合约
forge build
```

### 启动 Next.js 前端

```bash
# 进入 nextjs 目录
cd packages/nextjs

# 启动开发服务器
yarn dev
```

## 项目结构

```
.
├── packages
│   ├── foundry          # 智能合约部分
│   │   ├── contracts    # Solidity 合约
│   │   ├── script       # 部署脚本
│   │   ├── test         # 合约测试
│   │   └── ...
│   └── nextjs           # 前端应用
│       ├── app          # 应用页面
│       ├── components   # React 组件
│       ├── hooks        # 自定义钩子
│       └── ...
├── README.md
└── package.json
```

## 贡献指南

欢迎任何形式的贡献！请先阅读我们的[贡献指南](CONTRIBUTING.md)。

### 开发流程

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 许可证

本项目基于 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 鸣谢

本项目基于 [Scaffold-ETH 2](https://github.com/scaffold-eth/scaffold-eth-2) 构建，感谢其提供的优秀开发模板。
