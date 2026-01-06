# 🚀 AWS Terraform Project — VPC | EC2 | ALB | S3 | IaC

This project provisions a **highly available AWS infrastructure using Terraform**, following real-world DevOps practices.  
It demonstrates Infrastructure-as-Code, AWS networking, automation, and load balancing.

---

## ✅ Architecture Overview
The infrastructure includes:

- Custom VPC (10.0.0.0/16)
- Two Public Subnets across different Availability Zones
- Internet Gateway + Public Route Table
- 2 Ubuntu EC2 Instances
- Apache installed via User-Data
- Application Load Balancer
- Target Group + Health Checks
- Terraform Remote Backend using S3

> Designed to simulate a real production-like cloud environment.

---

## 🧠 Key Learnings
- Terraform remote backend & state handling
- VPC subnetting + routing concepts
- Understanding ALB + Target Group behavior
- Debugging 503 health check failures
- IMDSv2 metadata handling in Ubuntu 24+
- Building repeatable, reproducible infrastructure

---

## 🛠️ Tech Stack
- Terraform  
- AWS (VPC, EC2, ALB, S3)  
- Ubuntu Linux  
- Cloud Networking

---

## 📁 Repository Structure
main.tf          → Core AWS resources
variables.tf     → Input variables
userdata.sh      → EC2 bootstrap automation
backend.tf       → Remote backend setup
README.md        → Documentation
---

## 🌍 Output
✔️ ALB DNS serves webpage  
✔️ Instance metadata displayed dynamically  
✔️ Both EC2 instances registered & healthy  
✔️ Fully automated Infrastructure as Code deployment  

---

## 🚀 Future Enhancements
- Route53 (Custom Domain)
- HTTPS + SSL via ACM
- Auto Scaling Group
- CloudWatch Monitoring
- Terraform Modules Conversion

---

## 🤝 Contributions
Suggestions & improvements are welcome!

---

## ⭐ Final Note
This project strengthened my understanding of AWS, Terraform, cloud networking, automation, and real-world DevOps workflows.

---

## 📬 Connect with Me
🔗 LinkedIn  
🧑‍💻 GitHub  
📧 Open to DevOps / Cloud opportunities
