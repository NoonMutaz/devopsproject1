
terraform {
  required_providers {
    minikube = {
      source  = "scott-the-programmer/minikube"
      version = "0.8.1"
    }
  }
}

provider "minikube" {
 kubernetes_version = "v1.35.1"
}

resource "minikube_cluster" "minikube_docker" {
    driver = "docker"
    cluster_name = "complete-devops-project"
    addons = [
        "default-storageclass",
        "storage-provisioner"
    ]
}
