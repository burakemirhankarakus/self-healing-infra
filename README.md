# 🚀 Self-Healing Infrastructure (AWS + Terraform)

**Tamamen AWS üzerinde çalışan, Infrastructure as Code (Terraform) ile kurulup kapatılabilen event-driven self-healing (kendi kendini iyileştiren) altyapı örneği.**

ECS üzerinde çalışan task sayısı hedefin altına düştüğünde:  
**CloudWatch Alarm → EventBridge Rule → SSM Automation Runbook → ECS Force New Deployment → Rollout COMPLETED → SNS Notification**

---

## 🔹 Özellikler

- **AWS-only, IaC-first** → Tüm kaynaklar Terraform ile yönetilir, harici bağımlılık yok.  
- **Event-driven self-healing** → ECS task düştüğünde otomatik iyileştirme.  
- **Gözlemlenebilirlik**:  
  - **CloudWatch Alarms** (RunningTaskCount)  
  - **SSM Automation Executions**  
  - **ECS Deployments & Tasks**  
- **Modüler Tasarım**:  
  - `iam/`  
  - `ssm_automation/`  
  - `eventbridge/`  
  - `cloudwatch_alarms/`  
  - `sns_chatbot/`  
  - `ecs_sample/` (Demo servis: Fargate + ALB)

---

## 🏗️ Mimari

![Architecture Diagram](./docs/architecture.png)

1. **CloudWatch Alarm** → `ECS/ContainerInsights • RunningTaskCount` hedefin altına düştüğünde **ALARM** durumuna geçer.  
2. **EventBridge Rule** → Sadece **ALARM** durumunu yakalar.  
3. **SSM Automation Runbook** →  
   - `self-heal-*-ecs-self-heal` dokümanını çalıştırır.  
   - `UpdateService (forceNewDeployment = true)` çağırır.  
   - **Rollout COMPLETED** olana kadar bekler.  
4. **SNS Bildirimleri** →  
   - **E-posta**  
   - (Opsiyonel) **Slack / AWS Chatbot**  
5. **IAM Rolleri**:  
   - `*-ssm-automation-role`: Runbook’un ECS üzerinde işlem yapabilmesi için.  
   - `*-events-invoke-role`: `ssm:StartAutomationExecution` ve `iam:PassRole` izinleri.  

---



## ⚡ Önkoşullar

- **AWS hesabı** ve yetkili kullanıcı/rol (örn. `burak-admin`)  
- **Terraform ≥ 1.5**  
- **AWS CLI** (opsiyonel, doğrulama için)  
- `aws configure` ile tanımlı kimlik bilgisi  

---

## 🚀 Hızlı Başlangıç

```bash
# 1) Repositories klonla
git clone https://github.com/burakemirhankarakus/self-healing-infra.git
cd self-healing-infra/terraform/envs/dev

# 2) Değişkenleri tanımla
cat > terraform.tfvars <<'EOF'
project_name   = "self-heal"
environment    = "dev"
region         = "eu-central-1"

notification_email = "senin@emailin"

ecs_cluster_name = "self-heal-dev-cluster"
ecs_service_name = "self-heal-dev-service"
desired_count    = 1
EOF

# 3) Kaynakları oluştur
terraform init
terraform apply -auto-approve


🧹 Temizlik (Destroy)

Sadece demo servisini kapatmak için:

terraform destroy -target=module.ecs -auto-approve


Tüm kaynakları kapatmak için:

terraform destroy -auto-approve

✅ Bu README, ChatGPT desteğiyle hazırlanmıştır.