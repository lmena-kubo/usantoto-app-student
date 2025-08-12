# Sistema de Themes - Centro Democrático App

Este directorio contiene la configuración completa del sistema de themes para la aplicación Centro Democrático, incluyendo fuentes personalizadas, paleta de colores y configuraciones de tema.

## Estructura de Archivos

```
theme/
├── app_colors.dart      # Paleta de colores de la aplicación
├── app_fonts.dart       # Configuración de fuentes Poppins
├── app_theme.dart       # Configuración principal del tema
├── theme.dart           # Archivo barrel (exporta todo)
├── examples/
│   └── theme_example.dart  # Ejemplos de uso
└── README.md           # Esta documentación
```

## Configuración Inicial

### 1. Aplicar el tema en main.dart

```dart
import 'package:flutter/material.dart';
import 'src/config/theme/theme.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Centro Democrático',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme, // Opcional
      home: MyHomePage(),
    );
  }
}
```

### 2. Importar el sistema de themes

```dart
import 'package:cdemocratico_app/src/config/theme/theme.dart';
```

## Uso de Fuentes

### Estilos Disponibles

La aplicación usa la fuente **Poppins** con los siguientes pesos:
- Regular (400)
- Medium (500) 
- SemiBold (600)
- Bold (700)

### Jerarquía Tipográfica

```dart
// Display - Para títulos muy grandes
AppFonts.displayLargeStyle()    // 56px
AppFonts.displayMediumStyle()   // 45px  
AppFonts.displaySmallStyle()    // 36px

// Headlines - Para títulos de sección
AppFonts.headlineLargeStyle()   // 32px
AppFonts.headlineMediumStyle()  // 28px
AppFonts.headlineSmallStyle()   // 24px

// Titles - Para títulos de contenido
AppFonts.titleLargeStyle()      // 22px
AppFonts.titleMediumStyle()     // 16px
AppFonts.titleSmallStyle()      // 14px

// Body - Para texto del cuerpo
AppFonts.bodyLargeStyle()       // 16px
AppFonts.bodyMediumStyle()      // 14px
AppFonts.bodySmallStyle()       // 12px

// Labels - Para etiquetas y botones
AppFonts.labelLargeStyle()      // 14px
AppFonts.labelMediumStyle()     // 12px
AppFonts.labelSmallStyle()      // 11px
```

### Ejemplos de Uso

```dart
// Título principal
Text(
  'Bienvenido',
  style: AppFonts.headlineLargeStyle(
    color: AppColors.primary,
  ),
)

// Título con peso personalizado
Text(
  'Sección Importante',
  style: AppFonts.titleLargeStyle(
    color: AppColors.onSurface,
    fontWeight: AppFonts.semiBold,
  ),
)

// Texto con decoración
Text(
  'Enlace importante',
  style: AppFonts.bodyLargeStyle(
    color: AppColors.primary,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.primary,
  ),
)

// Estilo completamente personalizado
Text(
  'Texto especial',
  style: AppFonts.customStyle(
    fontSize: 18,
    fontWeight: AppFonts.medium,
    color: AppColors.secondary,
    letterSpacing: 1.2,
  ),
)
```

## Uso de Colores

### Paleta Principal

```dart
// Colores del Centro Democrático
AppColors.primary          // #253D6B (Azul principal)
AppColors.primaryLight     // #4F6491 (Azul claro)
AppColors.primaryDark      // #1A2B4B (Azul oscuro)

// Colores secundarios
AppColors.secondary        // #2196F3 (Azul secundario)
AppColors.secondaryLight   // #6EC6FF
AppColors.secondaryDark    // #0069C0
```

### Colores de Estado

```dart
AppColors.success          // Verde para éxito
AppColors.warning          // Naranja para advertencias
AppColors.error            // Rojo para errores
AppColors.info             // Azul para información
```

### Colores de Superficie

```dart
AppColors.surface          // Blanco para superficies
AppColors.background       // Gris claro para fondo
AppColors.onSurface        // Negro para texto en superficies
AppColors.onBackground     // Negro para texto en fondo
```

### Ejemplos de Uso

```dart
// Container con color primario
Container(
  color: AppColors.primary,
  child: Text(
    'Texto en primario',
    style: AppFonts.bodyLargeStyle(
      color: AppColors.onPrimary,
    ),
  ),
)

// Gradiente
Container(
  decoration: BoxDecoration(
    gradient: AppColors.primaryGradient,
  ),
)

// Color con opacidad
Container(
  color: AppColors.withOpacity(AppColors.primary, 0.1),
)
```

## Widgets Pre-configurados

El tema ya incluye configuración para todos los widgets de Material Design:

- **Botones**: ElevatedButton, TextButton, OutlinedButton
- **Campos de entrada**: TextField, TextFormField
- **Navegación**: AppBar, BottomNavigationBar, TabBar
- **Contenedores**: Card, Dialog, BottomSheet
- **Controles**: Checkbox, Switch, Radio
- **Otros**: Chip, Divider, SnackBar

### Ejemplo de Uso

```dart
// Los widgets usan automáticamente el tema configurado
ElevatedButton(
  onPressed: () {},
  child: Text('Botón Principal'),
)

TextField(
  decoration: InputDecoration(
    labelText: 'Nombre',
    hintText: 'Ingresa tu nombre',
  ),
)

Card(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Contenido de la tarjeta'),
  ),
)
```

## Extensión del Sistema

### Agregar Nuevos Colores

1. Agregar el color en `app_colors.dart`:
```dart
static const Color newColor = Color(0xFF123456);
```

2. Usarlo en la aplicación:
```dart
AppColors.newColor
```

### Agregar Nuevos Estilos de Fuente

1. Agregar el estilo en `app_fonts.dart`:
```dart
static TextStyle customButtonStyle({
  Color? color,
  TextDecoration? decoration,
}) => _baseStyle(
  fontSize: 18,
  fontWeight: semiBold,
  color: color,
  letterSpacing: 1.0,
  decoration: decoration,
);
```

2. Usarlo en la aplicación:
```dart
AppFonts.customButtonStyle(color: AppColors.primary)
```

## Mejores Prácticas

1. **Consistencia**: Usa siempre los estilos predefinidos antes de crear nuevos
2. **Semántica**: Usa colores semánticamente correctos (success para éxito, error para errores)
3. **Accesibilidad**: Los colores ya tienen contraste suficiente para accesibilidad
4. **Escalabilidad**: Extiende el sistema en lugar de crear estilos ad-hoc
5. **Documentación**: Documenta cualquier extensión que agregues

## Archivo de Ejemplo

Revisa `examples/theme_example.dart` para ver ejemplos completos de cómo usar todo el sistema de themes en la práctica. 