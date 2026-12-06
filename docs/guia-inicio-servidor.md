# Guía de Incio de la Aplicación en el Servidor de Venvidrio

Abre la carpeta con el código fuente de la aplicación (la carpeta se llama "zona-decoracion-venvidrio" y está guardada en el escritorio) con VSCode (presiona click derecho en la carpeta, y selecciona "Abrir con Code").

Una vez abierto VSCode con el código fuente, abre una terminal (presiona Control + J) y ejecuta los siguientes comandos:

1. Activa el entorno virtual:

   ```bash
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned ;
   .\venv\Scripts\Activate.ps1
   ```

   Si todo sale bien, deberías de observar (venv) seguido de la ruta del directorio.

2. Ejecución del Backend: Para encender el sevidor backend ejecuta el siguiente comando:

   ```bash
   uvicorn backend.main:app --host 0.0.0.0 --port 8000 --reload
   ```

   O en caso de error, ejecuta:

   ```bash
   python -m uvicorn backend.main:app --host 0.0.0.0 --port 8000 --reload
   ```

3. Ejecución del Frontend:

   El código compilado del Frontend se encuentra en la ruta "C:\Program Files\nginx-1.24.0\html".

   No obstante, para ejecutar el Frontend, solo necesitas abrir el archivo nginx.exe (en "C:\Program Files\nginx-1.24.0\nginx.exe") con doble click.

4. Abre el panel de control de XAMPP (puedes buscarlo en windows como "XAMPP Control Panel"). Una vez abierto, deberás de presionar "start" en Apache y MySQL para encender el gestor de base de datos.
   - De ser necesario, importa la base de datos inicial de la aplicación en "db/venvidrio_zona_decoracion.sql"
