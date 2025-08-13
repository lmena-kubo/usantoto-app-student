import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Validadores comunes que pueden ser reutilizados en toda la aplicación
class CommonValidators {

  static const String  expNames = r'[a-zA-ZñÑáéíóúÁÉÍÓÚ ]';

  static RegExp regexName(){
    return RegExp(expNames);
  }

  CommonValidators._();

  /// Valida que un campo no esté vacío
  static String? required(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return message ?? 'Este campo es requerido';
    }
    return null;
  }

  /// Valida formato de email (mejorado)
  static String? email(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return 'El correo electrónico es requerido';
    }

    // Regex mejorado para validar formato de email
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return message ?? 'Ingresa un correo electrónico válido';
    }
    return null;
  }

  /// Valida formato de teléfono colombiano
  static String? phone(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return 'El número de teléfono es requerido';
    }

    // Limpiar espacios, guiones y paréntesis
    final cleanValue = value.replaceAll(RegExp(r'[\s\-\(\)]'), '');

    // Validar que solo contenga números
    if (!RegExp(r'^\d+$').hasMatch(cleanValue)) {
      return 'El número solo debe contener dígitos';
    }

    // Validar longitud (10 dígitos para Colombia)
    if (cleanValue.length != 10) {
      return message ?? 'El número debe tener 10 dígitos';
    }

    return null;
  }

  /// Valida documento de identidad
  static String? document(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return 'El documento es requerido';
    }

    // Validar que solo contenga números
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'El documento solo debe contener números';
    }

    // Validar longitud mínima
    if (value.trim().length < 6) {
      return message ?? 'El documento es muy corto';
    }

    // Validar longitud máxima
    if (value.trim().length > 15) {
      return message ?? 'El documento es muy largo';
    }

    return null;
  }

  static String? validatesPassword(String value,{String? message,bool fromLogin = true}) {

    if (value.trim().isEmpty) {
      return 'Ingresa tu contraseña';
    }

    if(!fromLogin){
      final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z]).{8,}$');
      if(!regex.hasMatch(value)){
        return "password_requirements".tr();
      }
    }

    return null;
  }

  /// Valida contraseña con criterios básicos
  static String? password(String? value, {String? message, int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }

    if (value.length < minLength) {
      return message ?? 'La contraseña debe tener al menos $minLength caracteres';
    }
    return null;
  }

  /// Valida longitud mínima
  static String? minLength(String? value, int minLength, {String? message}) {
    if (value == null || value.isEmpty) return null;

    if (value.length < minLength) {
      return message ?? 'Debe tener al menos $minLength caracteres';
    }
    return null;
  }

  /// Valida longitud máxima
  static String? maxLength(String? value, int maxLength, {String? message}) {
    if (value == null || value.isEmpty) return null;

    if (value.length > maxLength) {
      return message ?? 'No debe exceder $maxLength caracteres';
    }
    return null;
  }

  /// Valida que solo contenga números
  static String? numeric(String? value, {String? message}) {
    if (value == null || value.isEmpty) return null;

    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return message ?? 'Solo se permiten números';
    }
    return null;
  }

  /// Combina múltiples validadores
  static String? combine(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) return result;
    }
    return null;
  }

  /// Valida confirmación de contraseña
  static String? confirmPassword(String? value, String? originalPassword, {String? message}) {
    if (value == null || value.isEmpty) return null;

    if (value != originalPassword) {
      return message ?? 'Las contraseñas no coinciden';
    }
    return null;
  }

  /// Valida credencial según tipo (email, documento o teléfono)
  static String? credential(String? value, CredentialType type) {
    switch (type) {
      case CredentialType.email:
        return email(value);
      case CredentialType.document:
        return document(value);
      case CredentialType.phone:
        return phone(value);
    }
  }
}

/// Enumeración para los tipos de credenciales de login
enum CredentialType {
  email,
  document,
  phone;

  /// Obtiene el label en español para mostrar en la UI
  String get label {
    switch (this) {
      case CredentialType.email:
        return 'Correo';
      case CredentialType.document:
        return 'Doc. de identidad';
      case CredentialType.phone:
        return 'Celular';
    }
  }

  /// Obtiene el hint para el input
  String get hint {
    switch (this) {
      case CredentialType.email:
        return 'ejemplo@correo.com';
      case CredentialType.document:
        return 'Ingresa tu documento';
      case CredentialType.phone:
        return 'Ingresa tu número';
    }
  }

  /// Obtiene el tipo de teclado apropiado
  TextInputType get keyboardType {
    switch (this) {
      case CredentialType.email:
        return TextInputType.emailAddress;
      case CredentialType.document:
      case CredentialType.phone:
        return TextInputType.number;
    }
  }
}

