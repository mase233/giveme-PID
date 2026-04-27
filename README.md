# giveme-PID

一个基于 OpenHarmony / HarmonyOS Next 与 DevEco Studio 构建的链接处理工具项目。

当前应用包含三个主要功能页：

- 首页
- 链接补全
- 链接清理

## 项目简介

这个项目用于处理和整理链接内容，当前代码结构已经包含应用入口、页面资源、测试目录以及 DevEco 工程配置，适合作为鸿蒙应用项目继续开发和迭代。

## 技术栈

- OpenHarmony / HarmonyOS Next
- ArkTS
- DevEco Studio
- hvigor

## 项目结构

```text
giveme-PID/
├─ AppScope/                # 应用级配置与资源
├─ entry/                   # 主模块
│  ├─ src/main/ets/         # ArkTS 页面与能力代码
│  ├─ src/main/resources/   # 图片、颜色、字符串等资源
│  ├─ src/test/             # 本地测试
│  └─ src/ohosTest/         # 设备测试
├─ hvigor/                  # 构建配置
├─ oh-package.json5         # 依赖配置
└─ hvigorfile.ts            # 工程构建入口
```

## 本地开发

推荐环境：

- DevEco Studio
- HarmonyOS Next SDK
- Git

打开方式：

1. 使用 DevEco Studio 打开项目根目录。
2. 等待依赖和工程索引完成。
3. 选择模拟器或真机运行。

## Git 说明

仓库已经配置了适合当前工程的 `.gitignore`，默认会忽略以下不需要提交的内容：

- `oh_modules/`
- `.hvigor/`
- `.idea/`
- `build/`
- `.preview/`
- `local.properties`

## 当前状态

- 已完成 Git 初始化
- 已生成首次提交
- 已适配上传到 GitHub 的基础仓库结构

## 后续建议

- 补充应用截图
- 补充更具体的功能说明
- 增加安装与使用示例
- 根据真实业务补充许可证信息

