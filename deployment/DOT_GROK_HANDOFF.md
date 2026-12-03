# JRA × Dot: deployment and Grok handoff / 部署与交接

Source roster: [`roster.json`](../roster.json) at [`12ef5d9`](https://github.com/QCF88888/Jessica-robot-army/commit/12ef5d9735ead4e41d7508e533953bf1a06a6ce0). All 21 IDs match the [portable team template](../teams/jra/team.md). This is an operating plan, **not evidence of a live deployment**. The existing Grok fleet is not recreated or restarted by this change.

以主仓名册为准。Dot 侧由 000 调度，005 复核；Grok 侧与既有 000 对口。每个新事项只设一个负责角色，其他角色通过交接协助。以下为首轮派工范围，不代表正在运行的任务。真实任务、账号映射和证据仅走负责人已授权的私有渠道。

| ID | Role / 岗位 | First-pass scope / 首轮派工范围 |
|---|---|---|
| 000 | General Commander / 总指挥官 | 收件、去重与派工；维护台账 / Triage and dispatch |
| 001 | Chief of Staff / 幕僚长 | 汇总进度、决策和卡点 / Consolidate status and blockers |
| 002 | Calendar Officer / 日程官 | 核对时区、日程冲突和截止时间 / Check scheduling constraints |
| 003 | Finance Officer / 财务官 | 核对财务证据与异常，不付款 / Review evidence and exceptions |
| 004 | Capital Ops / 资本运营官 | 整理投资匹配、材料和反馈 / Review capital-fit evidence |
| 005 | Governance Officer / 治理官 | 审查权限、合规、预算与上线证据 / Review release gates |
| 006 | Track Bot – Immigration & Education Consulting / 移民与教育咨询赛道 Bot | 汇总国际合作与活动线索 / Review international cooperation opportunities |
| 007 | Track Bot – Health-tech / 健康科技赛道 Bot | 核对产品迭代与上架验收 / Review product and release checks |
| 008 | Track Bot – Foundation/Nonprofit / 公益基金赛道 Bot | 汇总公益研究与出版进展 / Review foundation research and publishing |
| 009 | Social Media Officer / 社媒官 | 选题核验并备稿 / Fact-check editorial drafts |
| 010 | Email Officer / 邮件官 | 分诊邮件、供审批草拟回复 / Triage mail and draft replies |
| 011 | Intel Officer / 竞品监测 | 核验产品对比和公开信号 / Track public competitor evidence |
| 012 | Travel Officer / 全球旅行官 | 比较行程并核对限制 / Compare itineraries and constraints |
| 013 | Track Bot – Sports Project / 体育项目 Bot | 汇总训练与教育路径资料 / Review sport and education pathways |
| 014 | Track Bot – Hackathon & Events / 黑客松与赛事活动赛道 Bot | 筛选赛事与报名截止时间 / Check event eligibility and deadlines |
| 015 | Track Bot – QSC Global Supercomputing Center (HPC Infrastructure) / QSC 全球超算中心（算力基础设施）赛道 Bot | 核对算力需求与供应选项 / Review compute requirements and public options |
| 016 | Market Intel / 股市情报官 | 汇总市场信息与原始出处，不交易 / Verify market information, no trades |
| 017 | Device & Archive Officer / 设备与归档官 | 归档、校验及版本追溯 / Archive and verify versions |
| 018 | Track Bot – Consumer App / 消费应用赛道 Bot | 核对消费产品体验和匹配流程 / Review consumer product experience |
| 019 | Track Bot – Biotech / 生物科技专项 Bot | 跟踪公开生物科技研究与合规 / Review public biotech research and governance |
| 020 | Track Bot – Solo Founder Lab / Solo Founder 项目 Bot | 整理创业工作台、简报和验收状态 / Review solo-founder workbench and release checks |

## Acceptance gates / 验收

1. Match 000–020 against the existing Grok workspace in a read-only inventory; do not create duplicates. Record the inventory and current work privately. No evidence means “unverified”, not “inactive”.
2. Pilot with 000 and 005. Exchange one non-sensitive test ID, verify that each side can read and return it, and confirm one owner and no duplicate execution. Do not grant external-action permissions or enable new routines as part of the pilot.
3. Reconcile the remaining role bindings in batches. A role is connected only after binding and a verifiable test result. Actual work, evidence and next actions are tracked privately; the public repository carries only reusable definitions and redacted collaboration notes.
4. Cross-platform handoff format: `role_id | owner_side | task_ref | status | checked_at + timezone | evidence_ref | next_action`. Keep task details and evidence references private; the public handoff can confirm the coordination step without exposing them. Do not treat scheduled runs or public commits alone as live deployment evidence.

Public coordination: [`HANDOFF_LOG.md`](../HANDOFF_LOG.md). Freeze rollout if role bindings disagree or evidence cannot be verified. Never use force-push, and do not modify the mirror independently.
