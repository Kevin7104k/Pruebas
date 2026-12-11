#!/bin/bash

while true;do
echo "====== GESTOR UNIVERSAL ======"
echo "¿QUE GESTION QUIERES UTILIZAR EL DIA DE HOY?"
echo "1. GESTIONAR USUARIOS Y GRUPOS"
echo "2. GESTIONAR CONTRASEÑAS"
echo "3. GESTIONAR PERMISOS Y PROPIETARIOS"
echo "4. GESTIONAR FIREWALL"
echo "5. GESTIONAR IPS y DNS"
echo "6. SALIR DEL PROGRAMA"

read -p "ELIGE EL GESTOR QUE QUIERAS UTILIZAR ESTA TAREA: " opcion

if [ "$opcion" -eq 1 ]; then

bash gestor_usu_gru.sh

elif [ "$opcion" -eq 2 ]; then

bash gestor_contrasenas.sh

elif [ "$opcion" -eq 3 ]; then

bash gestor_permisos.sh

elif [ "$opcion" -eq 4 ]; then

bash gestor_firewall.sh

elif [ "$opcion" -eq 5 ]; then

bash gestor_ips.sh

elif [ "$opcion" -eq 6 ]; then
echo "SALIENDO DE LOS GESTORES, MUCHAS GRACIAS POR UTILIZARLO."
break

else
	echo "OPCION INVALIDA, PORFAVOR ELIJA ENTRE EL 1 AL 6"
fi 

done
