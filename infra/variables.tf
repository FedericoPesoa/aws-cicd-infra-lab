variable "instance_type" {
  description = "Tipo de instancia EC2 (verificar cual es elegible para Free Tier en tu cuenta)"
  type        = string
  default     = "t3.micro"
}

variable "availability_zone" {
  description = "Zona de disponibilidad para la subred publica"
  type        = string
  default     = "us-east-1a"
}
