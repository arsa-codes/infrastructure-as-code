variable "aws_region" {
  description = "La région AWS pour le déploiement"
  type        = string
  default     = "eu-west-3" # Paris
}

variable "instance_type" {
  description = "Le type d'instance EC2"
  type        = string
  default     = "t2.micro"
}
