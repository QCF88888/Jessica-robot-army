# 域名续费规则（治理官 005）
> Jessica 2026-12-15 定。执行：006 WDEO Coo；治理记录：005 治理官。

## 监控域名
wdeo.org.cn、qcf.org.cn、jjfit.tech、neumanntech.space、wishcode.ch（运营域名）。

## 规则
- 到期前 14 天提醒 Jessica，并确保运营域名按时续费。
- 每周巡检；剩余 ≤21 天即标记处理，因为每周只查一次，这样保证至少提前 14 天提醒。
- 续费要花钱：机器人只提醒和准备，付款前须 Jessica 确认。
- 续费入口：.cn / .tech / .space 在阿里云 北京诺伊曼科技 域名控制台；wishcode.ch 在 Hostpoint。

## 台账（2026-12-15）
| 域名 | 注册商 | 注册日期 | 到期日期 | 来源 | 续费入口 |
|---|---|---|---|---|---|
| wdeo.org.cn | 阿里云（万网） | 2026-07-17 | 2036-07-17 | CNNIC WHOIS（whois.chinaz.com） | 阿里云 北京诺伊曼科技 域名控制台 |
| qcf.org.cn | 阿里云（万网） | 2026-08-26 | 2036-08-26 | CNNIC WHOIS（whois.chinaz.com） | 阿里云 北京诺伊曼科技 域名控制台 |
| jjfit.tech | Alibaba Cloud (HiChina) | 2026-06-05 | 2036-06-05 | RDAP | 阿里云 北京诺伊曼科技 域名控制台 |
| neumanntech.space | Alibaba Cloud (HiChina) | 2026-05-05 | 2036-05-05 | RDAP | 阿里云 北京诺伊曼科技 域名控制台 |
| wishcode.ch | Hostpoint AG | 2026-10-25 | 2027-10-24 | 018 购买记录（CHF 5/年，持有人 WDEO Forum GmbH）；.ch 注册局不公开到期日 | Hostpoint |

## 详情
- 台账：[domains/domain_registry.md](../domains/domain_registry.md)
- 巡检脚本：[domains/domain_check.sh](../domains/domain_check.sh)（0 正常，1 剩余 ≤21 天或日期未知，2 错误）
