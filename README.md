# 🚧 AWS Infrastructure with EKS and Terraform

This repository is a **work in progress** project focused on building a complete, modular, and automated **EKS (Elastic Kubernetes Service)** infrastructure on **AWS** using **Terraform**.

The goal is to showcase the design and deployment of cloud-native infrastructure following **Infrastructure as Code (IaC)** best practices — including scalability, automation, and security.

---

## 🧩 Project Overview

The project aims to:

- Provision a **VPC** with public and private subnets.
- Deploy an **EKS cluster** with managed node groups.
- Configure **IAM roles and policies** for cluster and node access.
- Enable **networking, auto-scaling, and secure communication**.
- Generate **outputs** for kubectl access and future automation.
- Optionally, integrate monitoring and GitOps pipelines.

When complete, running `terraform apply` will create a fully functional, production-ready Kubernetes environment on AWS.

---

## ⚙️ How It Works

Terraform reads the `.tf` configuration files and:

1. Defines the AWS resources required for the cluster.
2. Plans infrastructure changes (`terraform plan`).
3. Applies the configuration (`terraform apply`).
4. Exposes connection data (`terraform output`).
5. Allows reproducible teardown (`terraform destroy`).

---

## 🧱 Project Structure

```
aws-infra-eks-terraform/
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── eks/
│ ├── cluster.tf
│ ├── node_groups.tf
│ ├── iam.tf
│ └── networking.tf
├── scripts/
│ └── configure-kubectl.sh
└── README.md
```

---

## 🛠️ Tech Stack

- **AWS** – EKS, IAM, VPC, EC2, CloudWatch  
- **Terraform** – Infrastructure as Code  
- **Kubernetes** – Cluster orchestration  
- **Bash** – Automation scripts  

---

## 🚀 Next Steps

- [ ] Finish EKS and VPC base configuration  
- [ ] Add auto-scaling node groups  
- [ ] Integrate monitoring (Prometheus, Grafana)  
- [ ] Enable cost optimization (Spot instances)  
- [ ] Add GitOps integration (ArgoCD or Jenkins)

---

## 📚 Learning Goals

This project demonstrates:
- Proficiency in **Terraform and AWS automation**  
- Understanding of **Kubernetes infrastructure**  
- Familiarity with **DevOps workflows** and CI/CD integration  
- Practical experience in **cloud provisioning and orchestration**

---

> ⚡ *Project in active development — stay tuned for updates.*
