set -e # Exit immediately if a command exits with a non-zero status

NAME="learn-kubernetes-api"
USERNAME="anuragbansall"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes manifest..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetching the main service"
kubectl get services ${NAME}-service

# After running the script, run minikube service ${NAME}-service to access the service