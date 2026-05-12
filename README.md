# cc-switch GLM Config

GLM model configuration, scripts, and docs for Claude Code / cc-switch workflows.

## Interview Highlights

- AI coding tooling configuration practice
- Windows and shell switching scripts
- Config validation scripts and setup docs

## Local Run

```powershell
npm install
npm run validate
```

## Verification

```powershell
npm run validate
```

---

## Original Project Notes

# cc-switch GLM Configuration

这是一个为cc-switch配置的GitHub仓库，用于在Claude Code中切换使用智谱清言(GLM)模型。

## 📋 项目概述

**目标**: 使用cc-switch工具在Claude Code中无缝切换到GLM模型进行AI辅助编码。

**支持的模型**:
- `glm-4-plus` - 更强大的GLM-4版本
- `glm-4` - 标准GLM-4版本
- `glm-4-mini` - 轻量级GLM-4版本

## 🚀 快速开始

### 1. 获取GLM API密钥

访问 [智谱清言官网](https://open.bigmodel.cn) 注册账户并获取API密钥。

### 2. 配置环境变量

```bash
# 复制示例文件
cp .env.example .env

# 编辑 .env 文件，填入您的密钥
# GLM_API_KEY=your_glm_api_key_here
```

### 3. 在cc-switch中导入配置

在cc-switch应用中：
1. 打开 Settings（设置）
2. 选择 "Import Configuration" 或 "导入配置"
3. 选择本仓库中的 `cc-switch-config.json` 文件
4. 选择 "GLM (via NewAPI)" 或 "GLM (Direct API)"

### 4. 启用GLM模型

```bash
# 使用cc-switch的CLI命令
cc-switch switch glm-newapi
cc-switch activate claude  # 激活Claude与GLM配置
```

## 📝 配置文件说明

### cc-switch-config.json

包含两种GLM配置方式：

#### 方式1: 通过NewAPI网关 (推荐)
- **优点**: 支持更多模型轮询、更稳定
- **API端点**: `https://api.newapi.pro/v1`
- **配置ID**: `glm-newapi`

#### 方式2: 直接使用GLM API
- **优点**: 更直接、延迟更低
- **API端点**: `https://open.bigmodel.cn/api/paas/v4`
- **配置ID**: `glm-direct`

## 🔑 API密钥获取

### 智谱清言(GLM)
1. 访问 https://open.bigmodel.cn
2. 注册/登录账户
3. 进入 "API密钥" 管理页面
4. 创建新的API密钥
5. 复制密钥到 `.env` 文件中的 `GLM_API_KEY`

### NewAPI (可选)
如果选择使用NewAPI网关：
1. 访问 https://www.newapi.pro
2. 注册账户
3. 在NewAPI中配置GLM模型支持
4. 获取NewAPI的API密钥

## 🎯 使用场景

### 场景1: 完全替代Claude为GLM
```bash
cc-switch switch glm-newapi
cc-switch set-default claude  # 设置Claude应用使用GLM
```

### 场景2: 在Claude和GLM之间切换
```bash
# 切换到GLM
cc-switch switch glm-newapi

# 切换回Claude (需要有Claude配置)
cc-switch switch claude-official
```

### 场景3: 混合使用
在cc-switch设置中配置多个provider，可以在Codex和Claude之间享受不同模型。

## 📖 GLM模型说明

| 模型 | 描述 | 推荐场景 |
|-----|------|--------|
| `glm-4-plus` | 最强性能版本 | 复杂代码生成、深度思考 |
| `glm-4` | 标准版本 | 一般编码任务 |
| `glm-4-mini` | 轻量级版本 | 快速响应、简单任务 |

## 🛠️ 故障排除

### 问题1: "Invalid API Key"
**解决方案**:
- 检查API密钥是否正确复制
- 验证API密钥是否已激活
- 确保`.env`文件中的密钥格式正确

### 问题2: "Connection timeout"
**解决方案**:
- 检查网络连接
- 尝试使用VPN
- 切换到`glm-direct`直接API端点
- 验证API端点是否可访问

### 问题3: "Rate limit exceeded"
**解决方案**:
- 等待一段时间后重试
- 升级到付费计划
- 使用NewAPI的负载均衡功能

## 📚 相关资源

- [cc-switch GitHub](https://github.com/Chumar2345/cc-switch)
- [智谱清言API文档](https://open.bigmodel.cn/docs)
- [NewAPI文档](https://www.newapi.pro/docs)
- [Claude Code文档](https://github.com/features/copilot/code)

## 💡 最佳实践

1. **定期更新**: 关注cc-switch和GLM的最新版本
2. **成本控制**: 使用NewAPI的负载均衡减少成本
3. **模型选择**: 根据任务复杂度选择合适的模型版本
4. **备用方案**: 保持至少两个provider配置以应对故障

## 📞 支持

遇到问题？
- 查看本仓库的 Issues
- 参考cc-switch官方文档
- 联系智谱清言技术支持

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交Issues和Pull Requests来改进此配置！

---

**最后更新**: 2026年3月20日
**版本**: 1.0.0

