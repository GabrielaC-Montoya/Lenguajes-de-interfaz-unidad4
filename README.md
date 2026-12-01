# Prácticas de la Unidad 4 - Lenguajes de Interfaz

Repositorio con las prácticas desarrolladas en clase durante la **Unidad 4** de la materia **Lenguajes de Interfaz**, enfocadas en el control de consola, programación híbrida e interacción con la API de Windows en arquitectura x86 (32 bits).

## Datos Académicos
* **Alumna:** Montoya Román Gabriela Concepción
* **Docente:** Dr. José Luis Medina Jiménez
* **Horario:** 9:00 - 10:00 A.M.

---

## Estructura del Repositorio

Haz clic en cualquiera de los archivos para ir directamente a su código fuente:

* 📁 **[Project1/](Project1/)**
  * 📄 [CambioColor.asm](Project1/CambioColor.asm)
  * 📄 [HibridaMain.c](Project1/HibridaMain.c)
  * 📄 [Hibrido.asm](Project1/Hibrido.asm)
  * 📄 [Deteccion.asm](Project1/Deteccion.asm)

---

## Descripción de las Prácticas

### 1. Posicionamiento del cursor y cambio de colores en consola
* **Archivo:** [`CambioColor.asm`](Project1/CambioColor.asm)
* **Descripción:** Programa en ensamblador MASM que modifica los colores de primer plano y fondo de la consola mediante `SetTextColor` y `Clrscr`, y posiciona el cursor en coordenadas específicas `(X, Y)` usando `Gotoxy` para escribir y sobrescribir cadenas de texto de manera controlada.

### 2. Programación híbrida entre C y Ensamblador
* **Archivos:** [`HibridaMain.c`](Project1/HibridaMain.c) y [`Hibrido.asm`](Project1/Hibrido.asm)
* **Descripción:** Implementación de programación mixta donde un programa principal en lenguaje **C** invoca un procedimiento externo escrito en **Ensamblador** (`Sumar`). Se utiliza la convención de llamadas `STDCALL` y `option casemap:none` para garantizar el enlazado correcto de símbolos y el paso de parámetros a través de la pila.

### 3. Consulta de unidades de almacenamiento y detección
* **Archivo:** [`Deteccion.asm`](Project1/Deteccion.asm)
* **Descripción:** Programa que interactúa directamente con la API de Windows (`kernel32.dll`) invocando `GetLogicalDrives` para obtener la máscara de bits de las unidades lógicas conectadas (de `A:\` a `Z:\`). Incluye un ciclo interactivo que permite actualizar la lista en tiempo real al conectar o desconectar una memoria USB.

---

## Entorno de Desarrollo y Ejecución
* **IDE:** Visual Studio 2022
* **Ensamblador:** Microsoft Macro Assembler (MASM 32-bit)
* **Librerías:** `Irvine32.inc` / `kernel32.lib`
