
# Reusable Terraform EKS Project (Dynamic Cluster Name & Region)

aws configure

AWS Access Key ID:        <PASTE>
AWS Secret Access Key:    <PASTE>
Default region name:      ap-south-1
Default output format:    json

aws sts get-caller-identity

output
{
  "Account": "xxxx",
  "Arn": "arn:aws:iam::xxxx:user/..."
}

aws sts get-caller-identity
terraform.tfvars


🧠 What makes this reusable for real DevOps work

You can create multiple clusters like this:

🔹 dev
cluster_name = "dev-eks"
region       = "ap-south-1"
🔹 stage
cluster_name = "stage-eks"
region       = "us-east-1"
🔹 prod
cluster_name = "prod-eks"
region       = "eu-west-1"

Deploy with:

terraform apply -var-file=dev.tfvars

terraform init
terraform validate
terraform plan
terraform apply
yes

⏳ EKS creation time:
🕐 15–20 minutes

aws eks --region ap-south-1 update-kubeconfig --name demo-eks
kubectl get nodes



## Change Values Every Time
Edit terraform.tfvars:
- region
- profile
- cluster_name
- CIDR
- subnets

## Step-by-Step Cluster Creation

### 1. Configure AWS
aws configure --profile <profile>

### 2. Initialize Terraform
terraform init

### 3. Validate
terraform validate

### 4. Plan
terraform plan

### 5. Apply
terraform apply

⏳ Takes 15–20 minutes

### 6. Configure kubectl
aws eks update-kubeconfig --region <your-region> --name <your-cluster-name> --profile <profile>

### 7. Verify
kubectl get nodes

---

## What Happens Internally

1. IAM user runs Terraform
2. IAM roles for EKS created
3. VPC & private subnets created
4. EKS control plane created
5. Node group created
6. kubeconfig updated
7. kubectl access gained

---

## Reuse for Multiple Environments

Create:
- dev.tfvars
- stage.tfvars
- prod.tfvars

Deploy:
terraform apply -var-file=dev.tfvars
