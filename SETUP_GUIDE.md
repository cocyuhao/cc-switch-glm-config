# cc-switch + GLM 完整设置指南

## 前置条件

- ✅ cc-switch 已安装（v3.0+）
- ✅ Claude Code 已安装
- ✅ Windows 10/11 系统
- ✅ 网络连接正常

## 第一步: 获取GLM API密钥

### 注册智谱清言账户

1. 打开浏览器，访问 [https://open.bigmodel.cn](https://open.bigmodel.cn)
2. 点击"注册"或"登录"
3. 填写注册信息（邮箱、密码）
4. 验证邮箱

### 创建API密钥

1. 登录后，进入 [API密钥管理](https://open.bigmodel.cn/usercenter/apikeys)
2. 点击"创建"或"新建API密钥"
3. 给密钥命名，例如："cc-switch-glm"
4. 复制完整的API密钥（格式: `xxxxxxxxxxxxxxxx`）
5. ⚠️ **重要**: 将密钥保存到安全的地方

## 第二步: 配置本地项目

### 1. 克隆仓库

```powershell
# 如果已有仓库，跳过此步
cd "C:\Users\Yy199\Desktop\git problom"
```

### 2. 配置环境变量

```powershell
# 编辑 .env 文件
# 使用你喜欢的文本编辑器打开 .env.example
# 改名为 .env 并填入API密钥

# 示例 .env 内容：
# GLM_API_KEY=你的实际密钥
# ACTIVE_PROVIDER=glm-newapi
```

### 3. 提交配置到Git

```powershell
git add .
git commit -m "feat: add GLM model configuration for cc-switch"
```

## 第三步: 在cc-switch中导入配置

### 1. 打开cc-switch应用

- 点击开始菜单
- 搜索并打开 "cc-switch"

### 2. 进入设置

1. 点击左菜单的 "Settings" (设置)
2. 选择 "Providers" (提供商)

### 3. 导入配置

**方法1: 通过UI导入**
1. 点击 "Import Provider Config" 或 "导入配置"
2. 选择本仓库中的 `cc-switch-config.json`
3. 选择 "GLM (via NewAPI)" 配置
4. 点击 "Import" (导入)

**方法2: 手动配置**
1. 点击 "Add Provider" (添加提供商)
2. 选择 "NewAPI"
3. 填入以下信息:
   - **Name**: GLM - SmartZhipu
   - **API Endpoint**: `https://api.newapi.pro/v1`
   - **API Key**: 粘贴你的GLM API密钥
4. 点击 "Save" (保存)

### 4. 配置Claude应用

1. 进入 "Claude" 应用设置
2. 选择 "Provider" (供应商)
3. 从下拉单选择 "GLM - SmartZhipu"
4. 点击 "Save" (保存)

## 第四步: 启用GLM + Claude集成

### 1. 在cc-switch中启用

1. 回到主界面
2. 在 "Available Apps" 中找到 "Claude Code"
3. 点击启用 (确保已勾选)
4. 验证下方显示的是 "GLM (via NewAPI)" 提供商

### 2. 启动Claude Code

1. 点击 "Claude Code" 按钮
2. 等待应用启动
3. 应用菜单中应显示 GLM 模型信息

## 第五步: 验证配置

### 测试Claude + GLM

在Claude Code中测试：

```
你好！请帮我检查这个Python代码：

```python
def fibonacci(n):
    if n <= 1:
        return n
    return fibonacci(n-1) + fibonacci(n-2)
```

这个实现有什么问题吗？
```

**预期结果**:
- ✅ Claude代理响应
- ✅ 响应中提到使用的是GLM-4模型
- ✅ 代码分析准确

## 常见API端点

### 智谱清言直接API
```
Endpoint: https://open.bigmodel.cn/api/paas/v4
Models: glm-4-plus, glm-4, glm-4-mini
Authentication: Bearer Token
```

### NewAPI网关
```
Endpoint: https://api.newapi.pro/v1
Models: 支持上述所有GLM模型
Features: 负载均衡、成本控制、路由管理
```

## 模型对比

| 特性 | GLM-4-Plus | GLM-4 | GLM-4-Mini |
|------|-----------|-------|------------|
| 性能 | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ |
| 速度 | 中等 | 较快 | 很快 |
| 成本 | 最高 | 中等 | 最低 |
| 推荐场景 | 复杂编码 | 一般任务 | 快速响应 |

## 环境变量完整列表

```bash
# 必需
GLM_API_KEY=your_api_key_here

# 可选
NEWAPI_API_KEY=new_api_key_for_gateway
ACTIVE_PROVIDER=glm-newapi
LOG_LEVEL=info
ENABLE_DEBUG=false
```

## Git提交规范

提交配置更改时使用以下规范：

```bash
# 添加新的GLM配置
git commit -m "feat: add GLM configuration for cc-switch"

# 更新API端点
git commit -m "fix: update GLM API endpoint URL"

# 改进文档
git commit -m "docs: improve GLM setup guide"

# 添加新模型支持
git commit -m "feat: add support for glm-4-extra model"
```

## 故障诊断

### 问题: "Provider not found"

```powershell
# 验证配置文件
cat cc-switch-config.json | ConvertFrom-Json

# 重启cc-switch应用
```

### 问题: "Invalid API Key"

1. 验证密钥格式: `密钥字符串长度应为32位`
2. 检查密钥是否已激活在智谱清言官网
3. 重新复制密钥（避免空格）

### 问题: "Connection refused"

1. 检查网络连接
2. 验证API端点是否可访问: `ping api.newapi.pro`
3. 尝试更改为直接API: `https://open.bigmodel.cn/api/paas/v4`

## 下一步

1. ✅ 配置完成后，享受GLM在Claude中的强大功能
2. 📖 查看 [README.md](README.md) 了解更多高级选项
3. 🔄 定期更新GLM模型和cc-switch版本
4. 💰 监控API使用量和成本

## 相关链接

- [cc-switch GitHub](https://github.com/Chumar2345/cc-switch)
- [智谱清言API文档](https://open.bigmodel.cn/docs)
- [Claude Code帮助](https://github.com/features/copilot/code)

---

**遇到问题？** 在本仓库提交Issue或参考官方文档获取帮助。
