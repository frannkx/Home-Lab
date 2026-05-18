variable "tenancy_ocid" {
  type        = string
  description = "El ID único de tu cuenta de Oracle Cloud"
}

variable "user_ocid" {
  type        = string
  description = "El ID de tu usuario en OCI"
}

variable "fingerprint" {
  type        = string
  description = "La huella digital de tu llave API (te la da OCI al subir la llave pública)"
}

variable "region" {
  type        = string
  default     = "us-ashburn-1" # Cambia esto por tu región asignada (ej. us-phoenix-1, sa-saopaulo-1, etc.)
}

variable "compartment_ocid" {
  type        = string
  description = "El ID del compartimento donde se creará la infraestructura"
}