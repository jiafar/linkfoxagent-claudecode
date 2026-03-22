# 🦊 LinkFoxAgent for Claude Code

跨境电商 AI Agent，41 个专用工具，覆盖亚马逊/TikTok/eBay/Walmart 产品调研、竞品分析、关键词追踪、评论洞察、专利检测、趋势分析、1688 采购。

## ⚡ 一键安装

```bash
git clone https://github.com/jiafar/linkfoxagent-claudecode.git ~/.claude/linkfoxagent
```

## 🔑 配置 API Key

1. 去 https://agent.linkfox.com 注册账号
2. 右上角 → 设置 → 创建 ApiKey
3. 配置环境变量：

**Mac / Linux：**
```bash
echo 'export LINKFOXAGENT_API_KEY=你的key' >> ~/.zshrc
source ~/.zshrc
```

**Windows PowerShell：**
```powershell
[System.Environment]::SetEnvironmentVariable('LINKFOXAGENT_API_KEY', '你的key', 'User')
```

## 🚀 开始使用

在任意项目目录启动 Claude Code：
```bash
cd 你的项目
claude
```

直接说中文就行：
```
> 帮我查一下亚马逊美国站 USB charger 的市场数据
> 分析 ASIN B00163U4LK 的评论，总结好评和差评
> 查一下 TikTok 上最近的新品排行
```

## 🛠️ 41 个工具一览

| 分类 | 工具 | 用途 |
|------|------|------|
| **Keepa** | 商品搜索、商品详情、价格历史 | 亚马逊历史数据 |
| **亚马逊前台** | 搜索模拟、商品详情、评论、以图搜图、ABA | 实时亚马逊数据 |
| **Sif** | ASIN关键词、流量来源、竞品数量 | 流量分析 |
| **卖家精灵** | 选产品、查竞品 | 选品调研 |
| **极目** | 细分市场评论/信息、产品挖掘 | 市场洞察 |
| **谷歌趋势** | 时下流行、关键词趋势 | 趋势分析 |
| **1688** | 商品榜单、选品库 | 供应商采购 |
| **TikTok** | 新品榜、商品搜索 | TikTok电商 |
| **Walmart** | 商品列表 | Walmart调研 |
| **eBay** | 商品列表 | eBay调研 |
| **专利** | 外观/发明专利、版权、商标检测 | 侵权排查 |
| **AI** | 主图分组、主图分析、标题分词 | 智能分析 |
| **沙箱** | 数据查询、Excel、Python | 数据处理 |

## 📖 详细文档

每个工具的参数说明在 `references/` 目录下，共 14 个文档。

## ❓ 常见问题

**Q: API Key 在哪获取？**
A: https://agent.linkfox.com → 设置 → 创建 ApiKey（需先购买套餐）

**Q: 任务执行要多久？**
A: 通常 1-5 分钟，复杂任务可能更久。

**Q: 支持哪些平台？**
A: 亚马逊（美/日/欧等多站点）、TikTok Shop、eBay、Walmart、1688

## 📄 License

MIT
