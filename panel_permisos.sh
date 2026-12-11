#!/bin/bash

echo "====== GESTOR DE PERMISOS ======"
echo "1. CONSULTAR PERMISOS, PROPIETARIO Y GRUPO"
echo "2. MODIFICAR PERMISOS"
echo "3. VOLVER AL MENU DE GESTORES"

read -p "¿CON QUE QUIERES EMPEZAR? (1-3): " opcion

if [ "$opcion" -eq 1 ]; then

    read -p "INTRODUZCA EL ARCHIVO O DIRECTORIO: " archivo

    if [ -e "$archivo" ]; then
        ls -ld "$archivo"
    else
        echo "EL ARCHIVO O DIRECTORIO NO EXISTE"
    fi

elif [ "$opcion" -eq 2 ]; then

    read -p "INTRODUZCA EL ARCHIVO O DIRECTORIO: " archivo

    if [ -e "$archivo" ]; then

        permisos=""

        if [ -d "$archivo" ]; then
            echo "PERFILES PARA DIRECTORIOS:"
            echo "1. PUBLICO: todos pueden acceder; solo el propietario puede modificar"
            echo "2. PRIVADO: solo el propietario tiene acceso"
            echo "3. COMPARTIDO: propietario y grupo tienen acceso completo"
            read -p "ELIJA UN PERFIL (1-3): " perfil

            if [ "$perfil" -eq 1 ]; then
                permisos=755
            elif [ "$perfil" -eq 2 ]; then
                permisos=700
            elif [ "$perfil" -eq 3 ]; then
                permisos=770
            fi
        else
            echo "PERFILES PARA ARCHIVOS:"
            echo "1. PUBLICO: todos pueden leer; solo el propietario puede modificar"
            echo "2. PRIVADO: solo el propietario puede leer y modificar"
            echo "3. COMPARTIDO: propietario y grupo pueden leer y modificar"
            echo "4. SCRIPT: propietario puede modificar y ejecutar; grupo puede leer y ejecutar"
            read -p "ELIJA UN PERFIL (1-4): " perfil

            if [ "$perfil" -eq 1 ]; then
                permisos=644
            elif [ "$perfil" -eq 2 ]; then
                permisos=600
            elif [ "$perfil" -eq 3 ]; then
                permisos=660
            elif [ "$perfil" -eq 4 ]; then
                permisos=750
            fi
        fi

        if [ -n "$permisos" ]; then
            if chmod "$permisos" "$archivo"; then
                echo "PERMISOS MODIFICADOS CORRECTAMENTE"
            else
                echo "NO SE PUDIERON MODIFICAR LOS PERMISOS"
            fi
        else
            echo "OPCION INCORRECTA"
        fi
    else
        echo "EL ARCHIVO O DIRECTORIO NO EXISTE"
    fi

elif [ "$opcion" -eq 3 ]; then

    bash gestor_universal.sh

else

    echo "OPCION INCORRECTA, VUELVA A EJECUTAR EL GESTOR UNIVERSAL OTRA VEZ."

fi