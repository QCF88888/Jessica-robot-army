# JRA SSL certificate workflow (set by Jessica, 2026-12-15)

Owner: 006 WDEO Coo. Governance record: 005 治理官.

## Rules
1. Free certificates first (Aliyun free personal test certificates, 20 per year; Let's Encrypt or host-managed free certificates). No paid certificates or paid add-ons.
2. Replacement certificate deployed at least 7 days before expiry.
3. Weekly inspection (Monday 09:00 Zurich) so every certificate stays valid. Weekly cadence means anything with 14 days or less is handled that week.
4. Jessica confirms before any application is submitted or deployed. Log every check and action.

## Sites
wdeo.org.cn, qcf.org.cn, jjfit.tech, neumanntech.space, wishcode.ch (plus www for each).

## Tools
- Check script: /workspace/jra/ssl/ssl_check.sh (exit 0 OK, 1 action needed, 2 error)
- Log: /workspace/wdeo/ssl/ssl_renewal_log.md
- Routine: ssl-7 "网站 SSL 证书每周巡检（提前 7 天续签）", Mondays 09:00 Zurich

## wdeo.org.cn free renewal on Aliyun (verified 2026-12-15)
1. Jessica scans the QR login as 北京诺伊曼科技. Never use the phone-login or registration page.
2. 数字证书管理服务 → SSL证书管理: apply on a spare free personal test instance, domain wdeo.org.cn (www added free with DNS verification), auto DNS verification.
3. After 已签发: 部署管理 → 云产品部署 → 云产品资源 → 服务器分组 → 云服务器ECS → 部署证书 on the wdeo ECS instance → 手动部署.
   Cert /etc/nginx/ssl/wdeo/wdeo.org.cn.pem, key /etc/nginx/ssl/wdeo/wdeo.org.cn.key, restart `systemctl restart nginx`.
4. Do NOT use 部署管理 → 云服务器部署 (paid quota, shows 立即购买).
5. Verify live with openssl. Do not revoke the old certificate.
2026-12-15 result: new free certificate deployed, live until 2027-03-15 00:59 Zurich. No cost.

## Other sites
qcf.org.cn, jjfit.tech, wishcode.ch use Let's Encrypt; neumanntech.space uses a Google Trust Services certificate shared by its hosting platform. These auto-renew; the weekly check flags them if they reach 14 days without renewing.
