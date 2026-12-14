
ECR_URL=203985431046.dkr.ecr.eu-north-1.amazonaws.com
REPO_URL=${ECR_URL}/churn-prediction-lambda
REMOTE_TAG="${REPO_URL}:v1"

LOCAL_IMAGE=churn-prediction-lambda

docker build -t ${LOCAL_IMAGE} .

aws ecr get-login-password --region "eu-north-1" \
 | docker login \
  --username AWS \
  --password-stdin ${ECR_URL}

  REMOTE_IMAGE_TAG="${ECR_URL}/churn-prediction-lambda:v1"

docker build -t ${LOCAL_IMAGE} .

docker tag ${LOCAL_IMAGE} ${REMOTE_IMAGE_TAG}
docker push ${REMOTE_IMAGE_TAG}

echo "Done"