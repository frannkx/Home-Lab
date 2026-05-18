#!/bin/bash

#crear role para terraform

pveum role add TerraformProv -privs "VM.Allocate VM.Clone VM.Config.CDROM VM.Config.CPU VM.Config.Disk VM.Config.HWType VM.Config.Memory VM.Config.Network VM.Config.Options VM.Monitor VM.PowerMgmt Datacenter.Audit SDN.Use"

#Crear usuario para terraform
pveum user add terraform-prov@pve --password "12345678"

#Asignar role al usuario
pveum acl modify / --user terraform-prov@pve --role TerraformProv

#Generar token de API para terraform
pveum user token add terraform-prov@pve terraform-token --privsep 0


#full-tokenid: terraform-prov@pve!terraform-token
#info: {"privsep":"0"}
#value: 271f8ca1-fb69-4875-bbab-925c47607b78

# Dar permisos al token a nivel de datacenter

pveum acl modify / --token 'terraform-prov@pve!terraform-token' --role TerraformProv

# forzar propagacion de rol en token
pveum acl modify / --token "terraform-prov@pve!terraform-token" --role TerraformProv --propagate 1

#continua el error

#Eliminacion de permisos anteriores
pveum acl delete / --token 'terraform-prov@pve!terraform-token' --role TerraformProv

#Asignar nuevamente el rol al token
pveum acl modify / --token 'terraform-prov@pve!terraform-token' --role PVEAdmin --propagate 1

#Verificar usuario base del token
pveum acl modify / --user terraform-prov@pve --role PVEAdmin

#Agregar roles faltantes al token
pveum role add TerraformFull -privs "VM.Allocate VM.Clone VM.Config.CDROM VM.Config.CPU VM.Config.Disk VM.Config.HWType VM.Config.Memory VM.Config.Network VM.Config.Options VM.Audit VM.PowerMgmt Datacenter.Audit SDN.Use Sys.Modify"

pveum role add TerraformFull  

pveum acl modify / --token 'terraform-prov@pve!terraform-token' --role PVEAdmin --propagate 1

pveum acl modify / --user terraform-prov@pve --role PVEAdmin --propagate 1

# ID token: terraform@pam!terraform-token
# Secret: 28163694-9057-4d49-90a2-9c1583fb6542