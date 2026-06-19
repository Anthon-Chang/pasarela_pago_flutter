# 💳 Pasarela de Pago Simulada — Flutter + Supabase

Aplicación móvil desarrollada en Flutter que simula el flujo completo de una pasarela de pago, registrando cada transacción en **Supabase (PostgreSQL)**. No procesa tarjetas reales; es una simulación con fines educativos.

> 🎓 Proyecto desarrollado como taller práctico en la **Escuela Politécnica Nacional (ESFOT)**.

---

## 📱 Pantallas

| Pantalla | Descripción |
|---|---|
| **Productos** | Lista de productos disponibles para comprar |
| **Resumen** | Detalle del producto seleccionado y total |
| **Pago** | Formulario con datos de tarjeta y validaciones |
| **Resultado** | Muestra si el pago fue aprobado o rechazado |
| **Historial** | Lista de todas las transacciones guardadas en Supabase |

---

## 🏗️ Arquitectura

```
Flutter App
    │
    ├── ProductosScreen   →  Selección de producto
    ├── ResumenScreen     →  Confirmación de compra
    ├── PagoScreen        →  Formulario + validaciones
    ├── ResultadoScreen   →  Resultado simulado
    └── HistorialScreen   →  Consulta de pagos
          │
          ▼
    supabase_service.dart
          │
          ▼
    Supabase (PostgreSQL)
    tabla: pagos_simulados
```

---

## ⚙️ Tecnologías

- [Flutter](https://flutter.dev/) 3.x
- [Supabase Flutter](https://pub.dev/packages/supabase_flutter) ^2.5.0
- Dart

---

## 🚀 Instalación y configuración

### 1. Clonar el repositorio

```bash
git clone https://github.com/Anthon-Chang/pasarela-pago-flutter.git
cd pasarela-pago-flutter
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Configurar Supabase

#### Crear la tabla

En el **SQL Editor** de tu proyecto Supabase ejecuta:

```sql
create table pagos_simulados (
  id uuid primary key default gen_random_uuid(),
  producto text not null,
  total numeric not null,
  titular text not null,
  ultimos4 text not null,
  estado text not null,
  fecha timestamptz default now()
);
```

#### Configurar políticas RLS

```sql
alter table pagos_simulados enable row level security;

create policy "allow_insert_anon"
on pagos_simulados for insert to anon
with check (true);

create policy "allow_select_anon"
on pagos_simulados for select to anon
using (true);
```

#### Agregar credenciales

En `lib/main.dart` reemplaza con tus credenciales de Supabase:

```dart
await Supabase.initialize(
  url: 'TU_SUPABASE_URL',
  anonKey: 'TU_SUPABASE_ANON_KEY',
);
```

> Puedes encontrar estos valores en **Project Settings → API** dentro de tu proyecto de Supabase.

### 4. Ejecutar la app

```bash
flutter run
```

---

## ✅ Validaciones del formulario

- Nombre del titular obligatorio (mínimo 3 caracteres)
- Número de tarjeta obligatorio con 16 dígitos (auto-formato `1234 5678 9012 3456`)
- Fecha de expiración obligatoria en formato `MM/AA`
- CVV obligatorio con 3 dígitos (campo oculto)

---

## 🔐 Seguridad

- ❌ No se guarda el número completo de tarjeta
- ❌ No se guarda el CVV
- ✅ Solo se persisten los **últimos 4 dígitos**, el producto, el total, el estado y la fecha
- ✅ El pago es una **simulación aleatoria** sin conexión a ninguna entidad bancaria real

---

## 🗄️ Estructura de la base de datos

**Tabla:** `pagos_simulados`

| Columna | Tipo | Descripción |
|---|---|---|
| `id` | uuid | Identificador único |
| `producto` | text | Nombre del producto comprado |
| `total` | numeric | Monto total de la compra |
| `titular` | text | Nombre del titular ingresado |
| `ultimos4` | text | Últimos 4 dígitos de la tarjeta |
| `estado` | text | `APROBADO` o `RECHAZADO` |
| `fecha` | timestamptz | Fecha y hora de la transacción |

---

## 📁 Estructura del proyecto

```
lib/
├── main.dart
├── models/
│   └── producto.dart          # Modelo y catálogo de productos
├── services/
│   └── supabase_service.dart  # Lógica de simulación e inserción
└── screens/
    ├── productos_screen.dart
    ├── resumen_screen.dart
    ├── pago_screen.dart
    ├── resultado_screen.dart
    └── historial_screen.dart
```

---

## 👤 Autor

**Anthon Chang Alvarez**  
Tecnología en Desarrollo de Software — ESFOT, Escuela Politécnica Nacional  
GitHub: [@Anthon-Chang](https://github.com/Anthon-Chang)