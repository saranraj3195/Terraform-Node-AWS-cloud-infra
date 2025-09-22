# Node + Terraform + GitHub Actions Sample

This sample repo demonstrates:
- A simple Node.js app
- Dockerfile to containerize the app
- Terraform code to provision an EC2 instance, S3 backend and DynamoDB for locking
- GitHub Actions workflow that builds & pushes the Docker image, then runs Terraform to provision infra

**Secrets required in GitHub repo settings:**
- AWS_ACCESS_KEY_ID
- AWS_SECRET_ACCESS_KEY
- AWS_REGION (optional, default us-east-1)
- DOCKERHUB_USERNAME
- DOCKERHUB_TOKEN
- DOCKERHUB_REPO (repo name, e.g. node-terraform-sample)
- TF_VAR_state_bucket (S3 bucket name for backend)
- TF_VAR_dynamodb_table (DynamoDB table name for locking)
- TF_VAR_docker_image (docker image like username/repo:latest) - optional
