cd infra
terraform init
terraform apply -var="project_id=my-gcp-project" -var="container_image=gcr.io/my-gcp-project/fullstack-app:latest"
