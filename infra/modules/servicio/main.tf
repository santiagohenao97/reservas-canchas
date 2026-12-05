# Un contenedor local gestionado por Terraform. No toca ninguna nube.
# Qué cambia en el sitio y qué reemplaza lo decide el proveedor, no tú:
#   memory                -> modificación en el sitio (~)
#   image, ports.external -> reemplazo (-/+)

# Los datos viven fuera del contenedor: sobreviven a un reemplazo (-/+).
resource "docker_volume" "datos" {
  name = "${var.nombre}-${var.entorno}-datos"
}

resource "docker_container" "contenedor" {
  name   = "${var.nombre}-${var.entorno}"
  image  = var.imagen
  memory = var.memoria_mb

  # Docker fija la swap en el doble de la memoria si no se declara; sin esta línea,
  # cada plan quiere "quitarla" (deriva permanente: ~ memory_swap = 512 -> null).
  memory_swap = var.memoria_mb * 2

  # Configuración por entorno, fuera de la imagen. Es la que lee app/main.py.
  env = ["DATABASE_PATH=/data/reservas.db"]

  ports {
    internal = 8000 # el puerto en el que escucha la aplicación dentro del contenedor
    external = var.puerto
  }

  volumes {
    volume_name    = docker_volume.datos.name
    container_path = "/data"
  }
}
