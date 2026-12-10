# lab-istio

Laboratório prático de Istio em Kubernetes, para testar o Istio como service mesh no lugar do Nginx.

## O que este lab faz

- Testa uma API simples em um cluster Kubernetes com Istio.
- Avalia tráfego, segurança e observabilidade através do Istio.
- Compara, na prática, o Istio com o Nginx como ponto de entrada e controle de tráfego.

## Stack

- Kubernetes (AKS na Azure)
- Istio
- Terraform + Terragrunt (IaC)
- Azure CLI
- Grafana (observabilidade, em estruturação)

## Estrutura do repositório

```
lab-istio/
├── iac/
│   ├── common.yaml / common_vars.yaml
│   ├── modules/
│   │   ├── azure-aks/
│   │   ├── azure-rg/
│   │   └── azure-vnet/
│   └── live/
│       ├── terragrunt.hcl
│       ├── backend.tf
│       ├── provider.tf
│       ├── dev/
│       └── stg/
├── k8s/                  # Manifestos (Gateway, VirtualService) — em estruturação
├── grafana/              # Observabilidade — em estruturação
├── pipeline/             # CI/CD — em estruturação
└── config_seguranca/     # Configurações de segurança
```

## Configuração base

- Resource group: `rg-istio-lab-dev`
- Região: `eastus`
- Terragrunt usado nos testes manuais: `0.56.26`

## Como rodar (testes manuais, Azure)

```bash
# Instalar o Terragrunt 0.56.26
sudo apt-get update
sudo apt-get install -y curl unzip
TG_VERSION=0.56.26
curl -L -o /tmp/terragrunt_linux_amd64 https://github.com/gruntwork-io/terragrunt/releases/download/v${TG_VERSION}/terragrunt_linux_amd64
sudo mv /tmp/terragrunt_linux_amd64 /usr/local/bin/terragrunt
sudo chmod +x /usr/local/bin/terragrunt
terragrunt --version
```

Depois, ajuste as variáveis em `iac/common_vars.yaml` e rode o Terragrunt a partir de `iac/live/dev`.

> Atenção: este lab provisiona recursos na Azure e pode gerar custo. Destrua o ambiente ao terminar os testes.

## Status

Lab educacional, em evolução. Os diretórios `k8s/`, `grafana/` e `pipeline/` ainda estão em estruturação, sem manifestos publicados.

## Autor

Vitor Santos — SRE N2, Claranet. Labs para validar na prática antes de levar para produção.
