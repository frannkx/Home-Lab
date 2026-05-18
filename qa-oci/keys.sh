# Crear la carpeta limpia
mkdir -p qa-oci
cd qa-oci

# Generar la llave privada RSA (Protegida)
openssl genrsa -out oci_api_key.pem 2048
chmod 600 oci_api_key.pem

# Generar la llave pública a partir de la privada
openssl rsa -pubout -in oci_api_key.pem -out oci_api_key_public.pem