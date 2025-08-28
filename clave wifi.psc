Algoritmo clave_wifi // No punto y coma aquí
	
    // Definición de variables para el SSID, clave y control de intentos
    Definir ssid, clave, ssid_ingresado, clave_ingresada Como Cadena;
    Definir intentos Como Entero;
	
    // Inicialización de las credenciales de la red y el número de intentos permitidos
    ssid <- "nombre ejemplo";
    clave <- "clave ejemplo";
    intentos <- 3;
	
    // Solicitar al usuario el nombre de la red
    Escribir "Ingrese el nombre de la red:";
    Leer ssid_ingresado;
	
    // Verificar si el SSID ingresado coincide con el SSID predefinido
    Si ssid = ssid_ingresado Entonces // ¡Aquí va 'Entonces' y NO punto y coma al final!
        // Si el SSID es correcto, entrar en un bucle para solicitar la clave
        // mientras queden intentos.
        Mientras intentos > 3 Hacer; // Este 'Hacer' se mantiene si tu PSeInt lo pide (error 116)
            Escribir "Ingrese la clave de la red (intentos restantes: ", intentos, "):";
            Leer clave_ingresada;
			
            // Verificar si la clave ingresada es correcta
            Si clave = clave_ingresada Entonces // ¡Aquí va 'Entonces' y NO punto y coma al final!
                Escribir "Conexion exitosa";
                intentos <- 0; // Se establece a 0 para terminar el bucle de intentos exitosamente
            Sino;
                intentos <- intentos - 1; // Decrementar el contador de intentos
                // Mensajes de error según los intentos restantes
                Si intentos = 0 Entonces // ¡Aquí va 'Entonces' y NO punto y coma al final!
                    Escribir "Clave incorrecta. No quedan intentos.";
                Sino;
                    Escribir "Clave incorrecta. Intente nuevamente.";
                FinSi; // Cierra el Si anidado
            FinSi; // Cierra el Si de la clave
        FinMientras; // Cierra el Mientras de los intentos
    Sino;
        // Si el SSID no coincide, informar que la red no existe
        Escribir "La red no existe";
    FinSi; // Cierra el Si del SSID
	
FinAlgoritmo // No punto y coma aquí