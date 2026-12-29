# JLU Gate 文档索引

这里是仓库内文档的总入口。用户向内容见根目录 [README](../README.md) 与 [SECURITY](../SECURITY.md)。

## Wiki 与新手教程

- [GitHub Wiki 总入口](https://github.com/yzsm385/JLUGate/wiki)
- [中文首页](wiki/Home.md) · [English Home](wiki/Home.en.md)
- [中文侧边栏](wiki/_Sidebar.md)

`docs/wiki/` 是 GitHub Wiki 的镜像：16 个主题、中英双语共 32 页，并附 14 张界面截图与图标。用户教程优先从 Wiki 阅读；更新 Wiki 后请同步这份镜像。

## 设计、协议与调研

- [架构设计与重构方案（含图）](design/JLUDrCOMSwiftPlan.html)
- [总计划](PLAN.md)
- [协议发现](protocol-findings.md)
- [网络探测调研](network-probing-research.md)
- [共享代理研究](RESEARCH-shared-proxy.md)
- [分析笔记](analysis/)

## 开发与维护

- [进度记录](progress.md)
- [运行手册](runbook.md)
- [施工清单](CHECKLIST.md)
- [待办与开放问题](OPEN-ITEMS.md)
- [连接路径冻结策略](connection-freeze.md)
- [界面文案编号表](UI-COPY.md)
- [历史计划](plans/)
- [课表功能计划](timetable/PLAN.md)

## 发布与运营

- [发布流程](PUBLISH.md)
- [版本发布记录](releases/)
- [品牌资源](branding/)
- [产品文案与推广](marketing/)
- [界面截图](screenshots/)

## GPA 网页工具

- [GPA 工具说明与维护](../gpa/README.md)
- [GPA 调研与规则文档](../gpa/docs/)
- [GPA 页面与数据](../gpa/)

## 目录约定

- `App/`：macOS App 的唯一源码；新版与旧版适配通过 `App/project.yml` / `App/Compat/project.yml` 分别配置
- `Sources/`：`JLUGateCore`、`JLUGateNet` 与 `jlugate-probe`
- `Tests/`：单元测试
- `Tools/`：模拟网关、模拟门户与研究工具
- `scripts/app/`：App 构建与签名
- `scripts/release/`：分发包制作
- `scripts/quality/`：隐私扫描与连接冻结检查
- `scripts/dev/`：本地联调诊断
- `scripts/hooks/`：Git 钩子
- `gpa/`：介绍主页、GPA 页面、资源、数据与生成脚本
- `docs/`：设计、开发与发布文档
