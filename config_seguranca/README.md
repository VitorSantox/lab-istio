# Security / Segurança — DevSecOps study points (in progress)

> English first, Portuguese below.

## English

This folder holds the security settings for the lab and the DevSecOps points we want to study, adapt and apply here before taking anything to production:

- **mTLS between services:** Istio PeerAuthentication in STRICT mode, so traffic between pods is encrypted and authenticated.
- **Authorization policies:** Istio AuthorizationPolicy with least privilege — only the gateway may call the test API, everything else denied by default.
- **Network policies:** Kubernetes NetworkPolicy as a second layer, in case the mesh is bypassed.
- **Secrets management:** no secrets in Git; use Azure Key Vault with Managed Identity / Workload Identity instead of static ARM_* credentials (credential.txt is only an empty template).
- **Image and IaC scanning in the pipeline:** Trivy for container images, tfsec/Checkov for Terraform, and kube-linter for manifests.
- **SAST and dependency scanning:** CodeQL / Dependabot on the repository.
- **Policy as code:** OPA Gatekeeper or Kyverno to block privileged pods, root containers and missing resource limits.
- **Audit and observability:** Istio access logs, Grafana alerts on 5xx and auth failures, and Azure Policy on the AKS cluster.

Status: in construction. These are study points to validate in the lab, not yet implemented manifests.

## Português

Esta pasta guarda as configurações de segurança do lab e os pontos de DevSecOps que queremos estudar, adequar e aplicar aqui antes de levar qualquer coisa para produção:

- **mTLS entre serviços:** PeerAuthentication do Istio em modo STRICT, para o tráfego entre pods ser criptografado e autenticado.
- **Políticas de autorização:** AuthorizationPolicy do Istio com menor privilégio — só o gateway pode chamar a API de teste, o resto negado por padrão.
- **Network policies:** NetworkPolicy do Kubernetes como segunda camada, caso o mesh seja contornado.
- **Gestão de segredos:** nenhum segredo no Git; usar Azure Key Vault com Managed Identity / Workload Identity em vez de credenciais ARM_* estáticas (o credential.txt é só um template vazio).
- **Scan de imagem e IaC na pipeline:** Trivy para imagens de container, tfsec/Checkov para Terraform e kube-linter para manifestos.
- **SAST e scan de dependências:** CodeQL / Dependabot no repositório.
- **Policy as code:** OPA Gatekeeper ou Kyverno para bloquear pods privilegiados, containers root e falta de limits de recursos.
- **Auditoria e observabilidade:** access logs do Istio, alertas no Grafana para 5xx e falhas de autenticação, e Azure Policy no cluster AKS.

Status: em construção. São pontos de estudo para validar no lab, ainda sem manifestos implementados.
