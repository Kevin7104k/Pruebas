#!/bin/bash

	echo "==== ¿QUE QUIERES GESTIONAR? ===="
	echo ""
	echo "1. QUIERO GENERAR UNA NUEVA CONTRASEÑA"
	echo "2. QUIERO GENERAR VARIAS CONTRASEÑAS"
	echo "3. QUIERO CAMBIAR LA CONTRASEÑA DE UN USUARIO EXISTENTE"
	echo "4. QUIERO CONSULTAR EL ESTADO DE LA CONTRASEÑA DE UN USUARIO"
	echo "5. QUIERO BLOQUEAR O DESBLOQUEAR LA CONTRASEÑA DE UN USUARIO"
	echo "6. QUIERO CONSULTAR LA POLITICA DE CADUCIDAD DE CONTRASEÑAS"
	echo "7. QUIERO CONFIGURAR LA POLITICA DE CADUCIDAD DE CONTRASEÑAS"
	echo "8. QUIERO OBLIGAR A CAMBIAR CONTRASEÑA DE UN USUARIO"
	echo "9. QUIERO VOLVER AL MENU DE GESTORES"

	read -p "ELIGE DEL 1 AL 9 LO QUE QUIERES GESTIONAR:" opcion

git 
	if [ "$opcion" -eq 1 ]; then

		echo "=== FORMATOS A ELEGIR ==="
		echo "1. Hexadecimal"
		echo "2. Base64"
		read -p "ELIGE EL FORMATO: " formato
		read -p "NUMERO DE BYTES: " bytes

		if [ "$formato" -eq 1 ]; then
			contrasena=$(openssl rand -hex "$bytes")
			echo "Contraseña: $contrasena"

		elif [ "$formato" -eq 2 ]; then
			contrasena=$(openssl rand -base64 "$bytes")
			echo "Contraseña: $contrasena"

		else
			echo "FORMATO INCORRECTO"
		fi

	elif [ "$opcion" -eq 2 ]; then

		read -p "¿CUANTAS CONTRASEÑAS QUIERES GENERAR?: " cantidad
		read -p "NUMERO DE BYTES POR CONTRASEÑA: " bytes

		for ((i=1; i<=cantidad; i++)); do
			contrasena=$(openssl rand -hex "$bytes")
			echo "Contraseña $i: $contrasena"
		done

	elif [ "$opcion" -eq 3 ]; then

		read -p "NOMBRE DEL USUARIO: " usuario

		if id "$usuario"; then
			sudo passwd "$usuario"
		else
			echo "USUARIO NO EXISTENTE"
		fi

	elif [ "$opcion" -eq 4 ]; then

		read -p "NOMBRE DEL USUARIO: " usuario

		if id "$usuario"; then
			sudo passwd -S "$usuario"
		else
			echo "USUARIO NO EXISTENTE"
		fi

	elif [ "$opcion" -eq 5 ]; then

		read -p "NOMBRE DEL USUARIO: " usuario

		if id "$usuario"; then

			echo "1. BLOQUEAR CONTRASEÑA"
			echo "2. DESBLOQUEAR CONTRASEÑA"
			read -p "ELIGE UNA OPCION: " opcion

			if [ "$opcion" -eq 1 ]; then
				sudo passwd -l "$usuario"

			elif [ "$opcion" -eq 2 ]; then
				sudo passwd -u "$usuario"

			else
				echo "LA OPCION NO SE HA PUESTO CORRECTAMENTE, PORFAVOR VUELVA A INTENTARLO"
        fi

    else
        echo "USUARIO NO EXISTENTE"
    fi

elif [ "$opcion" -eq 6 ]; then

    read -p "NOMBRE DEL USUARIO: " usuario

    if id "$usuario"; then
        sudo chage -l "$usuario"
    else
        echo "USUARIO NO EXISTENTE"
    fi

elif [ "$opcion" -eq 7 ]; then

    read -p "NOMBRE DE USUARIO: " usuario

    if id "$usuario"; then

        read -p "DIAS MAXIMOS DE VALIDEZ: " maximo
        read -p "DIAS MINIMOS ENTRE CAMBIOS: " minimo
        read -p "DIAS DE AVISO: " aviso

        sudo chage -M "$maximo" "$usuario"
        sudo chage -m "$minimo" "$usuario"
        sudo chage -W "$aviso" "$usuario"

        echo "POLITICA DE CADUCIDAD:"
        sudo chage -l "$usuario"

    else
        echo "USUARIO NO EXISTENTE"
    fi

elif [ "$opcion" -eq 8 ]; then

    read -p "NOMBRE DEL USUARIO: " usuario

    if id "$usuario"; then
        sudo chage -d 0 "$usuario"
        echo "CAMBIO OBLIGATORIO DE CONTRASEÑA CONFIGURADO"
    else
        echo "USUARIO NO EXISTENTE"
    fi
	
elif [ "$opcion" -eq 9 ]; then

bash gestor_universal.sh

else
    echo "OPCION INCORRECTA, VUELVA A EJECUTAR EL GESTOR UNIVERSAL OTRA VEZ."
fi