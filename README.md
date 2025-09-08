Self-Healing Infrastructure (AWS + Terraform)

ECS’te çalışan task sayısı düşününce CloudWatch alarm veriyor; EventBridge olayı yakalayıp SSM Automation runbook’unu çalıştırıyor. Runbook ECS servisine force new deployment atıyor ve rollout COMPLETED olana kadar bekliyor. Bildirimler SNS ile geliyor. Tamamı Terraform ile kurulup kapatılabiliyor.

AWS-only, IaC-first: Dış bağımlılık yok, her şey Terraform ile.

Event-driven self-healing: Alarm → EventBridge → Runbook → ECS.

Gözlemlenebilir: CloudWatch Alarm History, SSM Executions, ECS Deployments.

Modüler tasarım: IAM, SSM, EventBridge, Alarmlar, Bildirim (SNS), örnek ECS.

Mimari

CloudWatch Alarm: ECS/ContainerInsights • RunningTaskCount hedefin altına düştüğünde ALARM.

EventBridge Rule: Sadece bu alarmın ALARM durumunu filtreler.

SSM Automation: self-heal-*-ecs-self-heal runbook’u

UpdateService (forceNewDeployment=true)

rollout COMPLETED olana kadar bekle.

SNS: E-posta (opsiyonel Slack/AWS Chatbot).

IAM:

*-ssm-automation-role (runbook’un ECS’te işlem yapması)

*-events-invoke-role (StartAutomationExecution + iam:PassRole)

Dizin Yapısı
self-healing-infra/
├─ docs/
│  └─ architecture.png
├─ terraform/
│  └─ envs/
│     └─ dev/
│        ├─ main.tf
│        ├─ variables.tf
│        ├─ outputs.tf
│        ├─ terraform.tfvars            # → yerelde, gizli (gitignore)
│        └─ .terraform.lock.hcl         # → commit’te kalır
└─ terraform/modules/
   ├─ iam/
   ├─ ssm_automation/
   ├─ eventbridge/
   ├─ cloudwatch_alarms/
   ├─ sns_chatbot/
   └─ ecs_sample/                       # demo servis (Fargate + ALB)

Önkoşullar

AWS hesabı ve bir kullanıcı/rol (ör. burak-admin)

Terraform ≥ 1.5

AWS CLI (isteğe bağlı doğrulamalar için)

aws configure ile kimlik bilgisi tanımlı

Hızlı Başlangıç
# 1) Klonla
git clone https://github.com/burakemirhankarakus/self-healing-infra.git
cd self-healing-infra/terraform/envs/dev

# 2) Değişkenleri tanımla (örnek)
cat > terraform.tfvars <<'EOF'
project_name   = "self-heal"
environment    = "dev"
region         = "eu-central-1"

notification_email = "senin@emailin"

ecs_cluster_name = "self-heal-dev-cluster"
ecs_service_name = "self-heal-dev-service"
desired_count    = 1
EOF

# 3) Kur
terraform init
terraform apply -auto-approve


terraform.tfvars repo’ya konmaz (gitignore’da). Örnek için terraform.tfvars.example bırakabilirsin.

Önemli Çıktılar (Outputs)

apply sonunda şu değerler görünür ve doğrulamada işe yarar:

ssm_document_name, ssm_document_arn

eventbridge_rule_name

ecs_running_alarm_name

automation_execution_role_arn, events_invoke_role_arn

(demo) alb_dns_name, alb_full_name

sns_topic_arn, sns_topic_name

Değişkenler

Başlıca değişkenler (tam liste için variables.tf):

Değişken	Örnek	Açıklama
project_name	self-heal	Kısa proje adı (tag/isim öneki)
environment	dev	Ortam etiketi
region	eu-central-1	Deploy bölgesi
notification_email	me@domain.com	SNS e-posta aboneliği
ecs_cluster_name	self-heal-dev-cluster	İzlenen ECS cluster
ecs_service_name	self-heal-dev-service	İzlenen ECS service
desired_count	1	Alarm eşiği için referans
Test Senaryosu

Task’ı durdur: ECS → Service → Tasks → tek task için Stop.

Alarm: CloudWatch → Alarms → …-ecs-running-lt-1 → ALARM olur; History’de geçiş görülür, e-posta düşer.

EventBridge: Rule → Monitoring’de invocation artar.

Runbook: Systems Manager → Automation → Executions → self-heal-…-ecs-self-heal →
adımlar ForceNewDeployment → WaitStabilize (ikisi de Success).

ECS: Service → Deployments/Tasks → yeni deployment & yeni Running task.

Alarm OK: Birkaç dakika sonra alarm OK’a döner; e-posta gelir.

ECS desired count’ı zaten korumak ister; SSM Executions kaydı çalıştığının asıl kanıtıdır.

Sorun Giderme

Execution görünmüyor: Region doğru mu? (tüm kaynaklar aynı bölgede olmalı)

AccessDenied / StartAutomationExecution: events_invoke_role’da ssm:StartAutomationExecution ve iam:PassRole var mı?

WaitStabilize takılıyor: ECS rollout’a bak; health check/target group ayarları.

Alarm “INSUFFICIENT_DATA”: treat_missing_data = "breaching" ve doğru dimensions (ClusterName/ServiceName).

Maliyet & Kapatma

Demo sırasında ALB + Fargate ücret yazar. Çalışman bittiğinde sadece demo’yu indir:

terraform destroy -target=module.ecs -auto-approve


Tümüyle kapatmak için:

terraform destroy -auto-approve

Bu yazı Chatgpt ile oluşturulmuştur.