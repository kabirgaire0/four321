#!/bin/bash
set -e

# --- Load environment variables ---
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
else
  echo ".env file not found!"
  exit 1
fi

# --- BACKEND INIT ---
echo "==== Initializing backend ===="
cd $BACKEND_DIR
./init_backend.sh
cd ../../

# --- FRONTEND INIT ---
echo "==== Initializing frontend ===="
if [ -d "$FRONTEND_DIR" ] && [ "$(ls -A $FRONTEND_DIR)" ]; then
  echo "Frontend folder exists — skipping create-vite."
else
  cd front
  ./init_frontend.sh
  cd ..
fi

# Always install npm deps and build frontend
cd $FRONTEND_DIR
npm install
npm run build
cd ../../

# --- DOCKER BUILD & PUSH ---
echo "==== Building Docker image ===="
docker build -t $IMAGE_NAME -f $DOCKERFILE_PATH .

echo "==== Pushing Docker image to GCP ===="
docker push $IMAGE_NAME

# --- TERRAFORM APPLY ---
echo "==== Applying Terraform infra ===="
cd infra
terraform init
terraform apply -auto-approve \
  -var="project_id=$PROJECT_ID" \
  -var="region=$REGION" \
  -var="container_image=$IMAGE_NAME"
cd ..

echo "==== Deployment complete! ===="
