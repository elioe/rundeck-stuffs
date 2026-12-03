# AKS setup notes

Commands used to stand up an AKS cluster for the manifests in this folder. Replace the variables first.

```bash
RESOURCE_GROUP=my-resource-group
CLUSTER_NAME=my-aks-cluster
ACR_NAME=myregistry            # Azure Container Registry name (globally unique)
LOCATION=eastus
```

## Login and container registry

```bash
az login

# build a local image (example: Ansible + pywinrm image for Rundeck)
docker build . -t ansible-pywinrm:3.3.0-1

az group create --name "$RESOURCE_GROUP" --location "$LOCATION"
az acr create --resource-group "$RESOURCE_GROUP" --name "$ACR_NAME" --sku Basic
az acr login --name "$ACR_NAME"

# login server is <ACR_NAME>.azurecr.io
az acr list --resource-group "$RESOURCE_GROUP" --query "[].{acrLoginServer:loginServer}" --output table

docker tag ansible-pywinrm:3.3.0-1 "$ACR_NAME.azurecr.io/rundeck-ansible-pywinrm:3.3.0-1"
docker push "$ACR_NAME.azurecr.io/rundeck-ansible-pywinrm:3.3.0-1"

az acr repository list --name "$ACR_NAME" --output table
az acr repository show-tags --name "$ACR_NAME" --repository rundeck-ansible-pywinrm --output table
```

## Cluster

```bash
az aks create --resource-group "$RESOURCE_GROUP" --name "$CLUSTER_NAME" \
  --node-count 2 --generate-ssh-keys --attach-acr "$ACR_NAME"

az aks install-cli        # only if kubectl is not installed yet
az aks get-credentials --resource-group "$RESOURCE_GROUP" --name "$CLUSTER_NAME"
kubectl get nodes

# server URL for the Rundeck Kubernetes plugins
az aks show --name "$CLUSTER_NAME" --resource-group "$RESOURCE_GROUP" --query fqdn -o tsv

# admin token for the Rundeck Kubernetes plugins
az aks get-credentials -g "$RESOURCE_GROUP" -n "$CLUSTER_NAME" -a -f - | grep token
```

## Ingress controller

```bash
kubectl create namespace k8singress-basic

helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm install nginx-ingress ingress-nginx/ingress-nginx --namespace k8singress-basic \
  --set controller.replicaCount=2 \
  --set controller.nodeSelector."kubernetes\.io/os"=linux \
  --set defaultBackend.nodeSelector."kubernetes\.io/os"=linux
```

> The original notes used the `stable/nginx-ingress` chart from `kubernetes-charts.storage.googleapis.com`, which was retired in 2020; the commands above use its replacement, `ingress-nginx`.
