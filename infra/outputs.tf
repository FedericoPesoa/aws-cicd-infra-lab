output "web_instance_id" {
  description = "ID de la instancia EC2"
  value       = aws_instance.web.id
}

output "web_public_ip" {
  description = "IP publica del servidor Nginx"
  value       = aws_instance.web.public_ip
}

output "web_url" {
  description = "URL para probar el despliegue en el navegador"
  value       = "http://${aws_instance.web.public_ip}"
}
