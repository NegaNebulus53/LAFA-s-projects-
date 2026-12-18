# LAFA — Gestión de Negocios

Aplicación web de demostración para microempresarios de San Martín de Porres (SMP), Lima, Perú.

## Funcionalidades
- Inicio de sesión de demostración con tres perfiles.
- Registro de ingresos y gastos con fecha, categoría, descripción y monto.
- Inventario de productos, unidades, costo, precio de venta y stock mínimo.
- Resumen diario, semanal y mensual.
- Proyección lineal del balance al cierre del mes.
- Exportación de movimientos a CSV.
- Diseño adaptable a móviles y escritorio.

## Uso
Abre `index.html` en un navegador moderno. Los datos se guardan localmente en el navegador mediante `localStorage`, separados por usuario de demostración.

### Credenciales de demostración
| Usuario | Contraseña |
|---|---|
| admin | Lafa2026! |
| bodega | SMP2026! |
| mercado | Feria2026! |

## Importante: alcance de esta versión
Esta entrega es un prototipo frontend. Las credenciales están escritas en el código del navegador y **no constituyen autenticación segura**. Los datos no se sincronizan entre dispositivos ni usuarios, y pueden perderse al limpiar los datos del navegador. No utilizar con información financiera real o sensible.

Antes de producción se requiere backend, base de datos, autenticación segura con contraseñas hasheadas, autorización por negocio/usuario, validación del lado servidor, copias de seguridad y HTTPS. Las proyecciones son extrapolaciones simples, no garantías de ganancias.

## Archivos
- `index.html`: aplicación completa (HTML, CSS y JavaScript).
- `INFORME.md`: informe de alcance, funcionalidades y próximos pasos.

---
LAFA · Herramientas simples para negocios locales.
