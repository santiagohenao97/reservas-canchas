terraform {
  required_version = ">= 1.5.0"

  # Estado local: sirve para practicar. En un equipo se usa un backend remoto con
  # bloqueo (ver infra/README.md). Nunca subas el archivo de estado al repositorio.
  backend "local" {}

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

module "servicio" {
  source = "../../modules/servicio"

  nombre     = var.nombre
  entorno    = var.entorno
  imagen     = var.imagen
  puerto     = var.puerto
  memoria_mb = var.memoria_mb
}
