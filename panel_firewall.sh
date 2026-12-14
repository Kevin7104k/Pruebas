    #!/bin/bash

    echo "====== ¿QUE QUIERES GESTIONAR? ======="
    echo "1. QUIERO CONSULTAR EL ESTADO DEL FIREWALL"
    echo "2. QUIERO ACTIVAR O DESACTIVAR EL FIREWALL"
    echo "3. QUIERO HABILITAR O BLOQUEAR LOS PUERTOS (TCP/UDP)"
    echo "4. QUIERO HABILITAR DESDE UNA DIRECCIÓN IP CONEXIONES"
    echo "5. QUIERO CONFIGURAR LAS POLITICAS PREDERTERMINADAS"
    echo "6. QUIERO REINICIAR EL FIREWALL"
    echo "7. QUIERO VOLVER AL MENU DE GESTORES"

    read -p "¿con que quieres gestionar? (1-7): " opcion

    if [ "$opcion" -eq 1 ]; then

         sudo ufw status

    elif [ "$opcion" -eq 2 ]; then

        echo "====== ¿QUE QUIERES HACER? ======"
        echo "1. ACTIVAR EL FIREWALL"
        echo "2. DESACTIVAR EL FIREWALL"

        read -p "¿QUE QUIERES HACER? (1-2): " opcion

        if [ "$opcion" -eq 1 ]; then
        sudo ufw enable
        
        elif [ "$opcion" -eq 2 ]; then
        sudo ufw disable

        else

        echo "LA OPCION NO SE HA PUESTO CORRECTAMENTE, PORFAVOR VUELVA A INTENTARLO"
        
        fi

    elif [ "$opcion" -eq 3 ]; then

    echo "====== ¿QUE QUIERES HACER? ======"
    echo "1. QUIERO HABILITAR LOS PUERTOS"
    echo "2. QUIERO BLOQUEAR LOS PUERTOS"

    read -p "¿QUE QUIERES HACER? (1-2): "    opcion
    read -p "¿QUE PUERTO QUIERES HABILITAR O BLOQUEAR?: " puerto
    read -p "¿ES PUERTO TCP O UDP?: " formato

    if [ "$opcion" -eq 1 ]; then
    sudo ufw allow "$puerto"/"$formato"

    elif [ "$opcion" -eq 2 ]; then

    sudo ufw deny "$puerto"/"$formato"

    else
    
    echo "LOS PARAMETROS INGRESADOS GENERAN DISCREPANCIAS, PORFAVOR VUELVA A INTENTARLO."

    fi

    elif [ "$opcion" -eq 4 ]; then

    read -p "INTRODUZCA UNA IP PARA LA CONEXION (EJ. 192.168.1.20): " ip

    sudo ufw allow from "$ip"

    elif [ "$opcion" -eq 5 ]; then
    
    echo "====== ¿QUE QUIERES HACER? ======"
    echo "1. HABILITAR LAS POLITICAS"
    echo "2. DESHABILITAR LAS POLITICAS"

    read -p "¿QUE QUIERES HACER? (1-2): " opcion

    if [ "$opcion" -eq 1 ]; then
    sudo ufw default allow outgoing

    elif [ "$opcion" -eq 2 ]; then

    sudo ufw default deny incoming

    else
        echo "LA OPCION NO SE HA PUESTO CORRECTAMENTE, PORFAVOR VUELVA A INTENTARLO"
    fi

    elif [ "$opcion" -eq 6 ]; then

    sudo ufw reload

    elif [ "$opcion" -eq 7 ]; then

    bash gestor_universal.sh

    else

        echo "OPCION INCORRECTA, VUELVA A EJECUTAR EL GESTOR UNIVERSAL OTRA VEZ."

    fi