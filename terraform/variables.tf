variable "image_name" {
  description = "Docker Hub application image"
  type        = string
  default     = "nidjz2307/devops-app:v1"
}

variable "host_port" {
  description = "Application host port"
  type        = number
  default     = 8083
}
