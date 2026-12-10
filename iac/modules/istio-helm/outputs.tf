output "istio_namespace" {
  value       = "istio-system"
  description = "Namespace where Istio was installed"
}

output "istio_version" {
  value       = var.istio_version
  description = "Installed Istio version"
}
