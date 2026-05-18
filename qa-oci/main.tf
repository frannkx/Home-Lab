terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 5.0"
    }
  }
}

provider "oci" {
  tenancy_ocid     = var.tenancy_ocid
  user_ocid        = var.user_ocid
  fingerprint      = var.fingerprint
  private_key_path = "${path.module}/oci_api_key.pem" # Lee la llave que generamos en el Paso 1
  region           = var.region
}

# Ejemplo base de una instancia Compute (Máquina Virtual)
resource "oci_core_instance" "kali_oci" {
  # Asegúrate de usar una forma/shape compatible con tu plan (ej. la VM.Standard.E4.Flex o Ampere A1 para Always Free)
  shape               = "VM.Standard.E4.Flex" 
  compartment_id      = var.compartment_ocid
  display_name        = "kali-security-lab-qa"
  availability_domain = "YOUR_AVAILABILITY_DOMAIN_HERE" # OCI te asigna uno por defecto (ej. UvXg:US-ASHBURN-AD-1)

  shape_config {
    ocpus         = 1
    memory_in_gbs = 4
  }

  source_details {
    source_type = "image"
    source_id   = "YOUR_KALI_OR_UBUNTU_IMAGE_OCID" # ID de la imagen del OS que vayas a usar
  }

  create_vnic_details {
    assign_public_ip = true
    subnet_id        = "YOUR_SUBNET_OCID_HERE" # Red virtual donde se conectará
  }

  metadata = {
    # Aquí puedes inyectar tu llave SSH pública de tu ThinkBook para poder entrar a la máquina
    ssh_authorized_keys = "ssh-rsa AAAAB3NzaC1yc2E..." 
  }
}