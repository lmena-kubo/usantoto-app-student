# Inyección de Dependencias para el Feature de Campus

Este directorio contiene la configuración de inyección de dependencias específica para el feature de Campus, siguiendo los principios de Clean Architecture.

## Estructura

- `campus_injection.dart`: Contiene la lógica para registrar todas las dependencias necesarias para el feature de Campus.
- `di.dart`: Archivo barril que exporta todos los componentes de inyección de dependencias.

## Uso

La inyección de dependencias a nivel de feature permite que este módulo sea más independiente y reutilizable, ya que:

1. Encapsula todas sus dependencias internas
2. No depende directamente del locator global de la aplicación
3. Puede ser inicializado bajo demanda

## Integración con la Aplicación

El feature de Campus se integra con la aplicación principal a través del archivo `dependency_injection.dart` en la raíz del proyecto, que llama a `initCampusInjection()` durante la inicialización de la aplicación.

## Ventajas

- **Modularidad**: El feature puede ser desarrollado y probado de forma aislada
- **Mantenibilidad**: Los cambios en este feature no afectan a otros módulos
- **Escalabilidad**: Facilita la adición de nuevas dependencias específicas del feature