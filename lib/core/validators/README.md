# Validadores Centralizados

Este módulo contiene todos los validadores comunes que se reutilizan en toda la aplicación, siguiendo principios de arquitectura limpia.

## CommonValidators

Clase que contiene validadores estáticos para campos comunes:

### Validadores Básicos

```dart
// Validar campo requerido
CommonValidators.required(value, message: 'Campo personalizado requerido')

// Validar email
CommonValidators.email(value)

// Validar teléfono (formato colombiano)
CommonValidators.phone(value)

// Validar documento de identidad
CommonValidators.document(value)

// Validar contraseña
CommonValidators.password(value, minLength: 8)
```

### Validadores de Longitud

```dart
CommonValidators.minLength(value, 3)
CommonValidators.maxLength(value, 50)
CommonValidators.numeric(value)
```

### Validadores Combinados

```dart
// Combinar múltiples validadores
CommonValidators.combine(value, [
  (v) => CommonValidators.required(v),
  (v) => CommonValidators.minLength(v, 6),
  (v) => CommonValidators.maxLength(v, 20),
])

// Confirmar contraseña
CommonValidators.confirmPassword(confirmValue, originalPassword)
```

### Validador Universal de Credenciales

```dart
// Valida según el tipo de credencial automáticamente
CommonValidators.credential(value, CredentialType.email)
CommonValidators.credential(value, CredentialType.document)
CommonValidators.credential(value, CredentialType.phone)
```

## Enums Centralizados

### CredentialType

Tipos de credenciales de login con propiedades útiles:

```dart
CredentialType.email.label         // "Correo"
CredentialType.email.hint          // "ejemplo@correo.com"
CredentialType.email.keyboardType  // TextInputType.emailAddress

CredentialType.document.label      // "Doc. de identidad"
CredentialType.phone.label         // "Celular"
```

### DocumentType

Tipos de documento de identidad:

```dart
DocumentType.cc.code              // "CC"
DocumentType.cc.displayName       // "Cédula de Ciudadanía"
DocumentType.ti.displayName       // "Tarjeta de Identidad"
DocumentType.ce.displayName       // "Cédula de Extranjería"
DocumentType.passport.displayName // "Pasaporte"
```

## Ejemplo de Uso en Widgets

```dart
CDInput(
  label: 'Email',
  validator: CommonValidators.email,
  keyboardType: CredentialType.email.keyboardType,
)

CDInput(
  label: 'Teléfono',
  validator: CommonValidators.phone,
  keyboardType: CredentialType.phone.keyboardType,
)

// Validador combinado
CDInput(
  label: 'Nombre de usuario',
  validator: (value) => CommonValidators.combine(value, [
    CommonValidators.required,
    (v) => CommonValidators.minLength(v, 3),
    (v) => CommonValidators.maxLength(v, 20),
  ]),
)
```

## Validadores Específicos por Feature

Las features pueden crear sus propios validadores que **reutilicen** los validadores comunes:

```dart
// lib/src/features/mi_feature/domain/validators/mi_feature_validators.dart
class MiFeatureValidators {
  static String? validateSpecialField(String? value) {
    // Reutilizar validador común como base
    final basicValidation = CommonValidators.required(value);
    if (basicValidation != null) return basicValidation;
    
    // Agregar lógica específica de la feature
    if (value!.contains('forbidden')) {
      return 'Este valor no está permitido';
    }
    
    return null;
  }
}
```

## Ventajas

1. **Consistencia**: Mismos mensajes y validaciones en toda la app
2. **Reutilización**: No duplicar código de validación
3. **Mantenibilidad**: Un solo lugar para cambiar validaciones comunes
4. **Testabilidad**: Fácil de probar de forma aislada
5. **Arquitectura Limpia**: Separación clara de responsabilidades 