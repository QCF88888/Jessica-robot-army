# SSL 证书续签规则（治理官 005）
> Jessica 2026-12-15 定。执行：006 WDEO Coo；治理记录：005 治理官。

## 管理网站
wdeo.org.cn、qcf.org.cn、jjfit.tech、neumanntech.space、wishcode.ch，及各自 www 主机。

## 规则
- 优先免费证书（阿里云免费个人测试证书、Let's Encrypt、托管平台免费证书）。
- 新证书至少在到期前 7 天部署完成。
- 每周一约 09:00（苏黎世时间）巡检全部证书；剩余 ≤14 天即当周处理，确保满足 7 天要求。
- 申请或部署前须 Jessica 确认。
- 不购买任何付费证书或付费附加服务。
- 新证书线上验证生效前，不吊销旧证书。
- 每次巡检和操作都要留记录。

## 基线（2026-12-15，苏黎世时间）
| 网站 | 签发方 | 到期 |
|---|---|---|
| wdeo.org.cn | DigiCert（阿里云免费证书） | 2027-03-15 00:59，2026-12-15 已续签并部署 |
| qcf.org.cn | Let's Encrypt | 2027-01-14 22:01 |
| jjfit.tech | Let's Encrypt | 2027-03-11 11:43 |
| neumanntech.space | Google Trust Services | 2027-01-31 13:07 |
| wishcode.ch | Let's Encrypt | 2027-01-23 14:25 |

## 详情
- 工作流：[ssl/JRA_SSL_Workflow_20261215.md](../ssl/JRA_SSL_Workflow_20261215.md)
- 巡检脚本：[ssl/ssl_check.sh](../ssl/ssl_check.sh)（0 正常，1 需处理，2 错误）
