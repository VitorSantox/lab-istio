#herda as config do arquivo principal
include "root" {
  path = find_in_parent_folders()
}

#aponta para o modulo criado
terraform {
  source = "../../../modules/istio-helm"
}

#define as dependencias
dependency "aks" {
  config_path = "../aks"
}

inputs = {
  istio_version = "1.24.1"
}
