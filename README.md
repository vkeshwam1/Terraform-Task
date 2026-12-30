# Terraform Task: EC2 Instances in Two Regions

Launches one Ubuntu 24.04 EC2 instance in each of two AWS regions from a single Terraform file (`main.tf`), using two aliased AWS providers.

- `us-east-1` (N. Virginia): `tf-ec2-us-east-1`
- `ap-south-1` (Mumbai): `tf-ec2-ap-south-1`

Tools: AWS EC2, Terraform v1.17.3, AWS CLI v2. Run from an Ubuntu 24.04 VM.

Output screenshots: see the Word file `Terraform Task Screenshot.docx` in this repo.

## Commands
- terraform init
- terraform validate
- terraform plan
- terraform apply
- aws ec2 describe-instances --region us-east-1 (and ap-south-1) to verify
- terraform destroy to clean up

Note: `t3.micro` was used because the account's free tier rejected `t2.micro`.
