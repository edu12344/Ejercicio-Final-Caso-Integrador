# Sistema de Gestion Hospitalaria - Caso Integrador (ESCOM)

## 1. Informacion del Proyecto
* Institucion: Escuela Superior de Computo (ESCOM) - IPN
* Asignatura: Bases de Datos
* Integrantes: [Tu Nombre Aqui]
* Opcion de Entrega: Opcion A (Repositorio y Reporte PDF)

## 2. Descripcion del Dominio
Este sistema implementa una base de datos relacional para la administracion de un centro hospitalario. El diseño permite gestionar personal medico, pacientes, infraestructura (salas), procesos clinicos (citas y diagnosticos) y control de suministros (medicamentos e inventario). 

El esquema consta de 8 tablas normalizadas con integridad referencial completa y un volumen de datos superior a las 100 tuplas.

## 3. Requisitos del Entorno
* PostgreSQL 14 o superior
* pgAdmin 4
* Docker y Docker Compose (opcional para despliegue en contenedores)

## 4. Guia de Instalacion y Ejecucion en pgAdmin 4

Para ejecutar el proyecto directamente en una instancia local de PostgreSQL:

1. Clonar el repositorio:
   git clone https://github.com/TuUsuario/Hospital_ESCOM.git

2. Crear la base de datos:
   - Inicie pgAdmin 4.
   - Haga clic derecho en "Databases" -> "Create" -> "Database".
   - Nombre la base de datos como: HospitalDB_Integrador.

3. Ejecutar el script SQL:
   - Seleccione la base de datos creada.
   - Abra la herramienta "Query Tool".
   - Cargue el archivo "script_poblado.sql" ubicado en este repositorio.
   - Presione la tecla F5 o el boton de ejecucion.
   - El script eliminara tablas previas, creara la nueva estructura y poblara 130 registros.

## 5. Guia de Instalacion con Docker

Para desplegar el entorno de base de datos de manera aislada usando contenedores:

1. Crear un archivo llamado "docker-compose.yml" en la raiz del proyecto con el siguiente contenido:

services:
  db:
    image: postgres:15
    container_name: postgres_hospital
    restart: always
    environment:
      POSTGRES_DB: HospitalDB_Integrador
      POSTGRES_USER: usuario_escom
      POSTGRES_PASSWORD: password123
    ports:
      - "5432:5432"
    volumes:
      - ./sql/script_poblado.sql:/docker-entrypoint-initdb.d/script_poblado.sql

2. Levantar el contenedor:
   Desde la terminal, ejecute:
   docker-compose up -d

3. Verificacion:
   Docker ejecutara automaticamente el script SQL al iniciar el contenedor por primera vez. Puede conectarse usando pgAdmin a traves del puerto 5432 con las credenciales definidas en el archivo.

## 6. Clasificacion de Consultas Analizadas
El proyecto incluye un analisis de 20 consultas complejas detalladas en el reporte PDF, clasificadas de la siguiente manera:

* Operadores basicos: 5 consultas (Seleccion, Proyeccion, Union, Interseccion, Diferencia).
* Reuniones (Joins): 5 consultas (Inner, Left, Natural).
* Agregacion: 5 consultas (Funciones COUNT, SUM, AVG, MAX).
* Avanzadas: 3 consultas de Division Relacional y 2 de Cuantificadores Universales.

Cada consulta cuenta con su expresion en Algebra Relacional, Calculo de Tuplas, Calculo de Dominios y codigo SQL.