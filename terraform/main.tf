resource "docker_image" "app" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_network" "app_network" {
  name = "terraform-network"
}

resource "docker_container" "app" {
  name  = "terraform-devops-app"
  image = docker_image.app.image_id

  ports {
    internal = 80
    external = var.host_port
  }

  networks_advanced {
    name = docker_network.app_network.name
  }
}
