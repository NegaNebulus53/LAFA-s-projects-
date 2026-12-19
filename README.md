# MiKaja — Gestión inteligente para pequeños negocios

Aplicación web de demostración para bodegas, comercios y microempresas del Perú.

## Funcionalidades
- Inicio de sesión de demostración con tres perfiles.
- Registro de ingresos y gastos.
- Inventario con unidades, costo, precio de venta y stock mínimo.
- Registro de ventas por producto: calcula el ingreso y descuenta existencias automáticamente.
- Pronóstico de demanda e inventario para los próximos 7 días.
- Recomendación de reposición y alertas de posible exceso de stock.
- Resumen diario, semanal y mensual.
- Proyección lineal de balance al cierre del mes.
- Exportación de movimientos a CSV.
- Diseño adaptable a móviles y escritorio.

## Pronóstico semanal
El modelo utiliza las ventas registradas por producto: 60% del promedio diario de unidades vendidas en los últimos 7 días y 40% del promedio diario de los 21 días anteriores. Proyecta la demanda de los próximos 7 días y sugiere reponer la demanda prevista más el stock mínimo, menos las existencias actuales. Si no hay historial suficiente, muestra “Datos insuficientes”.

La estimación es orientativa. Todavía no contempla estacionalidad, feriados, promociones, cambios de precio, demanda perdida por quiebre de stock ni tiempos de entrega del proveedor. La precisión depende de registrar todas las ventas y mantener el inventario actualizado.

## Fuentes públicas de contexto
Las fuentes sectoriales se usan como contexto del mercado peruano, no como ventas históricas de cada tienda:
- [PRODUCEmpresarial – Bodegas](https://www.producempresarial.pe/comercio-interno-bodegas/)
- [INEI – Perú: Estructura Empresarial 2024](https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2045/libro.pdf)
- [Datos Abiertos – Censo Nacional de Mercados de Abastos (CENAMA)](https://www.datosabiertos.gob.pe/dataset/censo-nacional-de-mercado-de-abastos-cenama-2016-ministerio-de-la-producci%C3%B3n-produce)
- [INEI – Sistema de Microdatos](https://proyectos.inei.gob.pe/microdatos/)

## Datos ficticios y cuentas de prueba
La primera vez que ingreses con cada cuenta en un navegador sin datos guardados, MiKaja crea automáticamente una bodega ficticia con cinco productos y 28 días de ventas simuladas. Cada cuenta recibe un conjunto distinto y separado para probar el pronóstico. Estos registros son inventados y no representan estadísticas reales del mercado.

| Bodega de ejemplo | Usuario | Contraseña |
|---|---|---|
| Bodega Los Pinos | admin | Lafa2026! |
| Bodega San Martín | bodega | SMP2026! |
| Puesto Mercado Central | mercado | Feria2026! |

## Uso
Abre `mikaja.html` en un navegador moderno. Los datos se guardan localmente mediante `localStorage`, separados por cuenta en ese navegador.

## Importante: alcance de esta versión
Esta entrega es un prototipo frontend. Las credenciales están escritas en el código del navegador y **no constituyen autenticación segura**. Los datos no se sincronizan entre dispositivos ni usuarios, y pueden perderse al limpiar los datos del navegador. No utilizar con información financiera real o sensible.

Antes de producción se requiere backend, base de datos, autenticación segura con contraseñas hasheadas, autorización por negocio/usuario, validación del lado servidor, copias de seguridad y HTTPS. Las proyecciones no garantizan ventas ni ganancias.

## Archivos
- `index.html`: página principal de GitHub Pages.
- `mikaja.html`: copia directa de la aplicación completa (HTML, CSS y JavaScript).
- `INFORME.md`: informe de alcance y próximos pasos.

---
MiKaja · Controla tu stock. Anticipa tus ventas.