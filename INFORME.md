# Informe de entrega — LAFA Gestión de Negocios

**Fecha:** 18 de diciembre de 2026  
**Repositorio:** NegaNebulus53/LAFA-s-projects-  
**Archivo principal:** index.html  
**Estado:** Prototipo frontend implementado y guardado en la rama principal.

## 1. Objetivo
Construir una herramienta web sencilla para que microempresarios de San Martín de Porres puedan llevar control básico de caja e inventario y consultar una estimación del resultado mensual.

## 2. Funcionalidades implementadas
1. **Acceso de demostración:** tres perfiles de usuario para probar la interfaz.
2. **Panel principal:** indicadores de ingresos, gastos, balance y cantidad de productos; resumen de movimientos y gráfico de los últimos siete días.
3. **Flujo de caja:** registro y eliminación de ingresos y gastos con fecha, descripción, categoría, monto y nota.
4. **Inventario:** registro y eliminación de productos, cantidades, stock mínimo, costo y precio de venta; cálculo del valor de inventario y alerta de stock bajo.
5. **Reportes:** resultados de hoy, semana y mes; exportación de movimientos en CSV.
6. **Proyección:** extrapolación del balance neto mensual según el promedio diario registrado hasta la fecha.
7. **Interfaz adaptable:** diseño para escritorio y dispositivos móviles, con textos en español y moneda en soles peruanos.

## 3. Credenciales de prueba
| Usuario | Contraseña | Perfil |
|---|---|---|
| admin | Lafa2026! | Administrador |
| bodega | SMP2026! | Bodega SMP |
| mercado | Feria2026! | Emprendimiento Mercado |

Son credenciales públicas de demostración. No deben reutilizarse como claves reales.

## 4. Alcance técnico y limitaciones
- Aplicación frontend autocontenida en `index.html`; no se incorporó un servidor ni una base de datos.
- Los registros se almacenan en `localStorage` en el navegador y se separan por nombre de usuario en ese mismo navegador.
- El inicio de sesión es solo una simulación: las contraseñas están presentes en el JavaScript que descarga el navegador. No hay protección real de cuentas ni aislamiento seguro de datos.
- Los datos no se sincronizan entre equipos, navegadores o usuarios.
- La proyección supone que el promedio diario observado se mantiene durante el resto del mes. No modela estacionalidad, demanda, días de cierre, inflación ni cambios de costos; no representa una garantía de ganancias.
- No se ha realizado una auditoría de seguridad ni una prueba de aceptación con microempresarios reales.

## 5. Recomendaciones para una versión de producción
1. Implementar backend y base de datos (por ejemplo, PostgreSQL).
2. Incorporar autenticación segura, contraseñas con hash robusto, sesiones seguras y recuperación de cuenta.
3. Separar los datos por negocio y aplicar autorización en el servidor.
4. Validar operaciones en backend, registrar auditoría y prevenir modificaciones no autorizadas.
5. Añadir copias de seguridad, exportación/importación y política de privacidad.
6. Mejorar el pronóstico usando historial suficiente, patrones semanales, estacionalidad y escenarios conservador/base/optimista.
7. Probar con usuarios de SMP para simplificar términos, formularios y flujo de registro.

## 6. Resultado
Se entregó una primera versión navegable que permite demostrar el flujo principal de gestión de caja e inventario. Es adecuada para revisión visual, demostración y pruebas locales con datos ficticios. **No está lista para manejar información financiera real ni para ofrecer cuentas seguras a clientes.**

## 7. Enlaces
- Aplicación: https://github.com/NegaNebulus53/LAFA-s-projects-/blob/main/index.html
- Repositorio: https://github.com/NegaNebulus53/LAFA-s-projects-
