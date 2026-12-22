output "container_name" {
  value = docker_container.app.name
}

output "network_name" {
  value = docker_network.app_network.name
}

output "application_url" {
  value = "http://localhost:${var.host_port}"
}
