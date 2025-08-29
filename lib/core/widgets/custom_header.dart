import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HeaderWidget extends StatelessWidget {
  // Configuración del avatar y usuario
  final String? avatarUrl;
  final bool showAvatar;
  final bool avatarWithBorder; // Para el borde celeste del avatar

  // Configuración de textos principales
  final String? primaryText;
  final String? secondaryText;
  final Color primaryTextColor;
  final Color secondaryTextColor;
  final double primaryTextSize;
  final double secondaryTextSize;
  final FontWeight primaryTextWeight;
  final FontWeight secondaryTextWeight;

  // Configuración de notificaciones
  final bool showNotification;
  final int? notificationCount;
  final VoidCallback? onNotificationPressed;

  // Configuración del botón back
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  // Configuración del contenido inferior
  final Widget? bottomWidget;
  final String? bottomText;
  final IconData? bottomIcon;
  final bool bottomIconWithBackground;

  // Configuración del avatar en la esquina superior derecha
  final bool showTopRightAvatar;

  const HeaderWidget({
    super.key,
    // Avatar y usuario
    this.avatarUrl,
    this.showAvatar = false,
    this.avatarWithBorder = false,

    // Textos principales
    this.primaryText,
    this.secondaryText,
    this.primaryTextColor = const Color(0xFFFFD600),
    this.secondaryTextColor = Colors.white,
    this.primaryTextSize = 24,
    this.secondaryTextSize = 20,
    this.primaryTextWeight = FontWeight.bold,
    this.secondaryTextWeight = FontWeight.w500,

    // Notificaciones
    this.showNotification = false,
    this.notificationCount,
    this.onNotificationPressed,

    // Botón back
    this.showBackButton = false,
    this.onBackPressed,

    // Contenido inferior
    this.bottomWidget,
    this.bottomText,
    this.bottomIcon,
    this.bottomIconWithBackground = false,

    // Avatar superior derecho
    this.showTopRightAvatar = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 226,
      width: double.infinity,
      child: Stack(
        children: [
          /// Fondo dividido en dos partes
          Column(
            children: [
              /// Parte superior con SVG (hasta donde llega la curva amarilla)
              SizedBox(
                height: 130, // Altura hasta donde llega el SVG
                width: double.infinity,
                child: SvgPicture.asset("assets/svg/header_home.svg", fit: BoxFit.fill),
              ),

              /// Parte inferior con color azul sólido
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFF1E3A8A), // Azul sólido para la parte inferior
                ),
              ),
            ],
          ),

          /// Contenido principal
          Padding(padding: const EdgeInsets.fromLTRB(20, 40, 20, 20), child: _buildContent()),

          /// Botón back con curva SVG en la parte inferior
          if (showBackButton) Positioned(left: 0, bottom: 0, child: _buildBackButton()),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Fila superior con avatar/textos y notificación
        Row(
          children: [
            /// Lado izquierdo - Avatar y textos
            if (showAvatar && !showTopRightAvatar) ...[
              _buildAvatar(),
              const SizedBox(width: 12),
              Expanded(child: _buildTexts()),
            ] else if (!showTopRightAvatar) ...[
              Expanded(child: _buildTexts()),
            ] else ...[
              // Solo textos cuando el avatar está arriba a la derecha
              Expanded(child: _buildTexts()),
            ],

            /// Lado derecho - Solo avatar si showTopRightAvatar está activo
            if (showTopRightAvatar && avatarUrl != null) ...[_buildAvatar()],
          ],
        ),

        /// Espaciado antes del contenido inferior
        const Spacer(),

        /// Contenido inferior (en la zona azul)
        Row(
          children: [
            /// Espacio para el botón back (si existe)
            if (showBackButton) const SizedBox(width: 70), // Espacio para la curva del back
            /// Contenido inferior
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (bottomWidget != null) ...[bottomWidget!] else if (bottomText != null) ...[_buildBottomContent()],
                ],
              ),
            ),

            /// Notificación en la parte inferior derecha (solo si no hay avatar arriba)
            if (showNotification && !showTopRightAvatar) ...[const SizedBox(width: 20), _buildNotificationIcon()],
          ],
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildAvatar() {
    if (avatarUrl == null) return const SizedBox.shrink();

    Widget avatar = CircleAvatar(radius: 25, backgroundImage: AssetImage(avatarUrl!));

    if (avatarWithBorder) {
      return Container(
        padding: const EdgeInsets.all(3),
        decoration: const BoxDecoration(color: Colors.lightBlue, shape: BoxShape.circle),
        child: avatar,
      );
    }

    return avatar;
  }

  Widget _buildTexts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (primaryText != null)
          Text(
            primaryText!,
            style: TextStyle(fontSize: primaryTextSize, fontWeight: primaryTextWeight, color: primaryTextColor),
          ),
        if (secondaryText != null)
          Text(
            secondaryText!,
            style: TextStyle(fontSize: secondaryTextSize, fontWeight: secondaryTextWeight, color: secondaryTextColor),
          ),
      ],
    );
  }

  Widget _buildBottomContent() {
    if (bottomText == null) return const SizedBox.shrink();

    return Row(
      children: [
        if (bottomIcon != null) ...[
          if (bottomIconWithBackground)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(color: Colors.lightBlue, shape: BoxShape.circle),
              child: Icon(bottomIcon!, color: Colors.white, size: 24),
            )
          else
            Icon(bottomIcon!, color: Colors.white, size: 24),
          const SizedBox(width: 15),
        ],
        Expanded(
          child: Text(
            bottomText!,
            style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationIcon() {
    return GestureDetector(
      onTap: onNotificationPressed,
      child: Stack(
        children: [
          const Icon(Icons.notifications, color: Colors.white, size: 28),
          if (notificationCount != null && notificationCount! > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: Text(
                  notificationCount.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBackButton() {
    return Stack(
      alignment: Alignment.center,
      children: [
        SvgPicture.asset("assets/svg/ic_back.svg", width: 57, fit: BoxFit.cover),
        Container(
          margin: const EdgeInsets.only(left: 8),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.lightBlue,
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: onBackPressed,
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}

// Ejemplos de uso corregidos:
class HeaderExamples extends StatelessWidget {
  const HeaderExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Configuración 1: Bienvenido, [Nombre del usuario] + Mi campus
            HeaderWidget(
              showAvatar: true,
              avatarWithBorder: true,
              avatarUrl: "assets/images/avatar.png",
              primaryText: "Bienvenido,",
              secondaryText: "[Nombre del usuario]",
              showNotification: true,
              notificationCount: 1,
              bottomText: "Mi campus",
              bottomIcon: Icons.school,
              bottomIconWithBackground: true,
            ),

            const SizedBox(height: 20),

            // Configuración 2: ¡Tu mejor elección Universidad Santoto!
            HeaderWidget(
              showTopRightAvatar: true,
              avatarUrl: "assets/images/avatar.png",
              primaryText: "¡Tu mejor elección",
              secondaryText: "Universidad Santoto!",
              primaryTextSize: 28,
              secondaryTextSize: 24,
              bottomText: "Santoto Tunja",
            ),

            const SizedBox(height: 20),

            // Configuración 3: Hola, [Nombre del usuario] + Negocios internacionales (con back)
            HeaderWidget(
              showAvatar: true,
              avatarWithBorder: true,
              avatarUrl: "assets/images/avatar.png",
              primaryText: "Hola,",
              secondaryText: "[Nombre del usuario]",
              showNotification: true,
              notificationCount: 1,
              showBackButton: true,
              bottomText: "Negocios\ninternacionales",
              onBackPressed: () => Navigator.pop(context),
            ),

            const SizedBox(height: 20),

            // Configuración 4: Hola, [Nombre del usuario] + Negocios internacionales + SAC
            HeaderWidget(
              showAvatar: true,
              avatarWithBorder: true,
              avatarUrl: "assets/images/avatar.png",
              primaryText: "Hola,",
              secondaryText: "[Nombre del usuario]",
              showNotification: true,
              notificationCount: 1,
              showBackButton: true,
              bottomWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Negocios internacionales",
                    style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(color: Colors.lightBlue, shape: BoxShape.circle),
                        child: const Icon(Icons.support_agent, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "SAC",
                        style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),
              onBackPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
