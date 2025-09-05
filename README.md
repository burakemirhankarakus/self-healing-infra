# AWS Self-Healing Infrastructure (Terraform)

**Amaç:** ECS Fargate üzerinde koşan bir servis bozulduğunda, **CloudWatch Alarm → EventBridge → SSM Automation Runbook** zinciriyle **otomatik iyileştirme** (force new deployment) yapmak ve sonucu **SNS/Slack** ile bildirmek.

**Hedefler**
- MTTR’ı düşürmek (Mean Time To Recovery)
- Event-driven otomasyon becerisini göstermek
- Tamamen AWS ekosistemi + IaC (Terraform)

**Klasör Yapısı**
- `terraform/modules/*` → (iam, ssm_automation, eventbridge, cloudwatch_alarms, sns_chatbot, ecs_sample)
- `terraform/envs/dev` → dev ortamı Terraform giriş dosyaları
- `docs/` → mimari diyagram, runbook.yaml, ekran görüntüleri

> Demo sonrası maliyeti önlemek için `terraform destroy` ile kapatacağız.
