#!/bin/bash

echo "====== GESTOR DE IP ======="
echo "1. QUIERO CONSULTAR LA IP"
echo "2. QUIERO GESTIONAR LA IP"
echo "3. QUIERO COMPROBAR CONECTIVIDAD"
echo "4. QUIERO TENER UNA RESOLUCION LOCAL"
echo "5. QUIERO CONFIGURAR EL DNS"
echo "6. QUIERO CONFIGURAR LA IP ESTATICA"
echo "7. QUIERO CONFIGURAR EL DHCP"
echo "8. VOLVER AL MENU DE GESTORES"

read -p "¿CON QUE QUIERES EMPEZAR? (1-8): " opcion

if [ "$opcion" -eq 1 ]; then

    ip address

elif [ "$opcion" -eq 2 ]; then

    echo "1. AÑADIR UNA IP"
    echo "2. ELIMINAR UNA IP"

    read -p "¿QUE QUIERES HACER? (1-2): " accion
    read -p "INTRODUZCA LA IP CON PREFIJO (EJ. 192.168.1.50/24): " ip
    read -p "INTRODUZCA LA INTERFAZ (EJ. enp0s3): " interfaz

    if [ "$accion" -eq 1 ]; then

        sudo ip addr add "$ip" dev "$interfaz"

    elif [ "$accion" -eq 2 ]; then

        sudo ip addr del "$ip" dev "$interfaz"

    else
        echo "LA OPCION NO SE HA PUESTO CORRECTAMENTE, PORFAVOR VUELVA A INTENTARLO"
    fi

elif [ "$opcion" -eq 3 ]; then

echo "====== ¿QUE QUIERES HACER? ======"
        echo "1. HACER DE FORMA CONVENCIONAL"
        echo "2. HACERLO CON EL PROTOCOLA ARP"
        echo ""
        echo "(SE DEBE INSTALAR LOS PAQUETES PARA LOS COMANDOS ARP PARA LA SEGUNDA OPCION)"
        echo "COMANDO DE INSTALACION: sudo apt install iputils-arping"

        read -p "¿QUE QUIERES HACER? (1-2)" opcion
        read -p "INTRODUZCA UNA IP PARA LA COMPROBACION (EJ. 192.168.1.20): " ip

        if [ "$opcion" -eq 1 ]; then

				ping "$ip"

			elif [ "$opcion" -eq 2 ]; then

				sudo arping -I enp0s3 -c 3 "$ip"

			else
				echo "LA OPCION NO SE HA PUESTO CORRECTAMENTE, PORFAVOR VUELVA A INTENTARLO"
        fi

	
elif [ "$opcion" -eq 4 ]; then

read -p "INTRODUZCA LA IP (EJ. 192.168.1.20): " ip
    read -p "INTRODUZCA EL NOMBRE (EJ. servidor-empresa): " nombre

    echo "$ip $nombre" | sudo tee -a /etc/hosts

    getent hosts "$nombre"

elif [ "$opcion" -eq 5 ]; then

read -p "INTRODUZCA LA IP (EJ. 192.168.1.20): " ip
    read -p "INTRODUZCA EL NOMBRE (EJ. servidor-empresa): " nombre

    echo "$ip $nombre" | sudo tee -a /etc/hosts

    getent hosts "$nombre"

elif [ "$opcion" -eq 6 ]; then

echo "CONEXIONES DISPONIBLES:"
    nmcli connection show

    read -p "NOMBRE EXACTO DE LA CONEXION: " conexion
    read -p "IP CON PREFIJO (EJ. 192.168.1.50/24): " ip
    read -p "PUERTA DE ENLACE (EJ. 192.168.1.1): " gateway
    read -p "DNS (EJ. 1.1.1.1 8.8.8.8): " dns

    if sudo nmcli connection modify "$conexion" \
        ipv4.method manual \
        ipv4.addresses "$ip" \
        ipv4.gateway "$gateway" \
        ipv4.dns "$dns"; then

        sudo nmcli connection up "$conexion"

    else
        echo "NO SE PUDO CONFIGURAR LA CONEXION"
    fi

elif [ "$opcion" -eq 7 ]; then

echo "CONEXIONES DISPONIBLES:"
    nmcli connection show

    read -p "NOMBRE EXACTO DE LA CONEXION: " conexion

    if sudo nmcli connection modify "$conexion" \
        ipv4.method auto \
        ipv4.addresses "" \
        ipv4.gateway "" \
        ipv4.dns ""; then

        sudo nmcli connection up "$conexion"

    else
        echo "NO SE PUDO CONFIGURAR DHCP"
    fi
	
elif [ "$opcion" -eq 8 ]; then

bash gestor_universal.sh

else

	echo "OPCION INCORRECTA, VUELVA A EJECUTAR EL GESTOR UNIVERSAL OTRA VEZ."

fi 