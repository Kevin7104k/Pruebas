    #!/bin/bash

    echo "==== ¿QUE QUIERES GESTIONAR? ===="
	echo ""
	echo "=== USUARIOS ==="
	echo "1. QUIERO CREAR UN NUEVO USUARIO"
	echo "2. QUIERO CREAR MULTIPLES USUARIOS"
	echo "3. QUIERO ELIMINAR UN USUARIO EXISTENTE"
	echo "4. QUIERO CONSULTAR ALGUN USUARIO"
	echo "5. QUIERO TENER LA LISTA DE USUARIOS"
	echo ""
	echo "=== GRUPOS ==="
	echo "6. QUIERO CREAR UN GRUPO"
	echo "7. QUIERO ELIMINAR UN GRUPO"
	echo "8. QUIERO PONER UN USUARIO EN UN GRUPO"
	echo "9. QUIERO QUITAR UN USUARIO DE UN GRUPO"
	echo "10. QUIERO TENER LA LISTA DE GRUPOS"
    echo "11. VOLVER AL MENU DE GESTORES"

	read -p "ELIGE DEL 1 AL 11 LO QUE QUIERES GESTIONAR: " opcion

		if [ "$opcion" -eq 1 ]; then

			read -p "NOMBRE DEL USUARIO: " usuario
			sudo adduser "$usuario"

		elif [ "$opcion" -eq 2 ]; then

    		read -p "¿CUANTOS USUARIOS QUIERE CREAR?: " cantidad

				if [[ "$cantidad" =~ ^[1-9][0-9]*$ ]]; then
				for ((i=1; i<=cantidad; i++)); do
					echo "CREANDO NUEVO USUARIO $i"
					read -p "NOMBRE DEL USUARIO: " usuario
					sudo adduser "$usuario"
				done
    		else
       		 echo "CANTIDAD INCORRECTA"
    		fi

		elif [ "$opcion" -eq 3 ]; then

			read -p "NOMBRE DEL USUARIO : " usuario
			read -p "¿QUIERES ELIMINAR LA CARPETA DEL USUARIO? (s/n): " respuesta
			if [ "$respuesta" = "s" ]; then
				sudo deluser --remove-home "$usuario"

			elif [ "$respuesta" = "n" ]; then
				sudo deluser "$usuario"

			else
				echo "OPCION INCORRECTA"
			fi
			
		elif [ "$opcion" -eq 4 ]; then

			read -p "NOMBRE DEL USUARIO: " usuario
			id "$usuario"

			elif [ "$opcion" -eq 5 ]; then

			echo "===== USUARIOS ====="
				cat /etc/passwd

		elif [ "$opcion" -eq 6 ]; then

			read -p "NOMBRE DEL GRUPO: " grupo
			sudo groupadd "$grupo"

		elif [ "$opcion" -eq 7 ]; then

			read -p "NOMBRE DEL GRUPO:" grupo
			sudo groupdel "$grupo"

		elif [ "$opcion" -eq 8 ]; then

			read -p "NOMBRE DEL USUARIO: " usuario
			read -p "NOMBRE DEL GRUPO: " grupo
			sudo usermod -aG "$grupo" "$usuario"
			
		elif [ "$opcion" -eq 9 ]; then

			read -p "NOMBRE DEL USUARIO: " usuario
			read -p "NOMBRE DEL GRUPO: " grupo
			sudo usermod -aG "$grupo" "$usuario"

		elif [ "$opcion" -eq 10 ]; then

			echo "===== GRUPOS ====="
				cat /etc/group

		elif [ "$opcion" -eq 11 ]; then

			bash gestor_universal.sh

		else

    		echo "OPCION INCORRECTA, VUELVA A EJECUTAR EL GESTOR UNIVERSAL OTRA VEZ."

		fi 