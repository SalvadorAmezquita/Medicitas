# MediCitas Starter

Proyecto base para **Angular + Node.js + MySQL** pensado para desarrollarse y ejecutarse en **Visual Studio Code** paso a paso.

## Qué incluye este ZIP
- `frontend/` → SPA en Angular 19 con componentes standalone.
- `backend/` → API REST en Node.js + Express + MySQL.
- `database/medicitas.sql` → base de datos con tablas y datos de prueba.
- Requisitos de la rúbrica ya contemplados en la estructura:
  - Angular 19+
  - standalone components
  - `inject()`
  - control flow con `@if` y `@for`
  - mínimo 3 servicios
  - mínimo 3 API's del backend
  - `@Input` y `@Output`
  - rutas, params, query params y navegación programática
  - formulario template y formulario reactivo
  - 2 extras Angular: **signals** y **NgClass**
  - UI sin `alert()` del navegador

---

## 1) Abrir en Visual Studio Code
Descomprime el ZIP y abre la carpeta raíz `medicitas-starter` en VS Code.

---

## 2) Base de datos MySQL
1. Crea una base de datos llamada `medicitas`.
2. Importa el archivo:

```sql
database/medicitas.sql
```

---

## 3) Configurar backend
Abre una terminal en VS Code:

```bash
cd backend
npm install
```

Copia `.env.example` como `.env` y ajusta tus datos:

```env
PORT=3000
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=123456
DB_NAME=medicitas
```

Ejecuta el backend:

```bash
npm run dev
```

Si todo sale bien, la API quedará en:

```bash
http://localhost:3000
```

---

## 4) Configurar frontend
En otra terminal de VS Code:

```bash
cd frontend
npm install
npm start
```

La app quedará en:

```bash
http://localhost:4200
```

---

## 5) Rutas del sistema
- `/`
- `/doctores`
- `/doctor/:id`
- `/agendar`
- `/mis-citas`
- `/contacto`
- `/admin/doctores`
- `/admin/citas`
- `/**` ruta no encontrada

---

## 6) APIs del backend incluidas
- `GET /api/especialidades`
- `GET /api/doctores`
- `GET /api/doctores/:id`
- `GET /api/citas`
- `GET /api/citas/:id`
- `POST /api/citas`
- `PUT /api/citas/:id`
- `POST /api/contactos`

---

## 7) Cómo lo iremos haciendo paso a paso
Este ZIP ya te deja una **base completa y ordenada** para arrancar en VS Code.

Orden sugerido:
1. Probar MySQL
2. Levantar backend
3. Probar APIs con navegador o Postman
4. Levantar frontend
5. Ir modificando pantalla por pantalla
6. Ajustar estilos
7. Hacer deploy al final

---

## 8) Nota importante
Este proyecto está preparado como **starter funcional y académico**.  
La idea es que desde aquí lo vayamos puliendo contigo **paso por paso**, sin romper lo ya hecho.
