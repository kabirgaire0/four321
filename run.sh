export PROJECT_ID="my-gcp-project"
export IMAGE_NAME="gcr.io/$PROJECT_ID/fullstack-app:latest"

# Build Docker image from repo root, using Dockerfile in docker/
docker build -t $IMAGE_NAME -f docker/Dockerfile .

# Push to GCP Container Registry
docker push $IMAGE_NAME
