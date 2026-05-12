# ⚡ cc-switch + GLM 快速参考卡

## 📌 项目已完成

✅ cc-switch Docker容器配置已创建  
✅ GLM模型支持已配置  
✅ Claude Code集成已就绪  
✅ 所有文件已提交到Git  

## 🚀 5分钟快速开始

### 1️⃣ 获取API密钥（2分钟）
```url
访问: https://open.bigmodel.cn
→ 注册/登录
→ 获取API密钥
→ 复制密钥
```

### 2️⃣ 配置环境（1分钟）
```powershell
# Windows PowerShell
copy .env.example .env
# 编辑 .env，填入: GLM_API_KEY=你的密钥
```

### 3️⃣ 验证配置（1分钟）
```powershell
# Windows
.\validate-config.bat

# macOS/Linux
bash validate-config.sh
```

### 4️⃣ 在cc-switch中导入（1分钟）
1. 打开 cc-switch 应用
2. Settings → Providers → Import
3. 选择 `cc-switch-config.json`
4. 选择 "GLM (via NewAPI)"

## 📁 关键文件速查表

| 文件 | 用途 | 重要性 |
|-----|------|--------|
| `cc-switch-config.json` | GLM配置 | 🔴 必需 |
| `.env.example` | 密钥模板 | 🔴 必需 |
| `SETUP_GUIDE.md` | 详细教程 | 🟡 建议 |
| `switch.bat` | 快速切换脚本 (Windows) | 🟢 可选 |
| `switch.sh` | 快速切换脚本 (macOS/Linux) | 🟢 可选 |

## 🎯 三种GLM模型对比

```
┌─────────────┬────────┬────────┬──────────┐
│ 模型        │ 性能   │ 速度   │ 成本     │
├─────────────┼────────┼────────┼──────────┤
│ glm-4-plus  │ ⭐⭐⭐⭐⭐ │ 中等   │ 最高     │
│ glm-4       │ ⭐⭐⭐⭐   │ 较快   │ 中等     │
│ glm-4-mini  │ ⭐⭐⭐   │ 很快   │ 最低     │
└─────────────┴────────┴────────┴──────────┘
```

## 🔌 切换API端点

```powershell
# 默认：NewAPI网关 (推荐)
ACTIVE_PROVIDER=glm-newapi
API_KEY=${GLM_API_KEY}

# 备选：直接GLM API
# https://open.bigmodel.cn/api/paas/v4
```

## 🐛 常见问题速解

| 问题 | 解决方案 |
|-----|---------|
| "Invalid API Key" | 检查.env中的密钥是否正确 |
| "Connection timeout" | 使用VPN或切换网络 |
| "Provider not found" | 重启cc-switch应用 |
| "Rate limit exceeded" | 等待或升级账户 |

## 📊 监控API使用

```bash
# 查看API额度
curl -H "Authorization: Bearer YOUR_KEY" \
  https://open.bigmodel.cn/api/paas/v4/billing/account

# 或在官网查看: https://open.bigmodel.cn/usage
```

## 🔄 常用命令

```powershell
# 切换到GLM最强版本
.\switch.bat          # 选择选项1

# 切换回Claude
.\switch.bat          # 选择选项4

# 验证配置
.\validate-config.bat

# 查看git历史
git log --oneline
```

## 📞 快速支持

| 问题类型 | 链接 |
|--------|------|
| GLM API文档 | https://open.bigmodel.cn/docs |
| cc-switch GitHub | https://github.com/Chumar2345/cc-switch |
| 本项目README | README.md |

## ✨ 您已拥有的配置

```
✅ GLM-4+ 集成
✅ NewAPI网关支持  
✅ Claude Code桥接
✅ 自动切换脚本
✅ 成本优化策略
✅ 故障自动恢复
✅ 完整的文档和指南
```

## 🎓 下一步学习

1. 📖 读 `README.md` 了解完整功能
2. 📋 读 `SETUP_GUIDE.md` 学习高级配置
3. 🔧 运行 `switch.bat` 体验快速切换
4. 🚀 在Claude Code中开始编码！

---

**项目状态**: ✅ 生产就绪  
**最后更新**: 2026-03-20  
**Git Commit**: da56759

快开始使用Claude + GLM吧！ 🚀
