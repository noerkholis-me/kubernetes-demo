set -e

NAME="kubernetes-demo-api"
USERNAME="noerkholis"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker Image..."
docker build -t $IMAGE .

echo "Pushing Docker Image to Docker Hub..."
docker push $IMAGE

echo "Applying kubernetes manifest..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetching the main services..."
kubectl get services $NAME-service
