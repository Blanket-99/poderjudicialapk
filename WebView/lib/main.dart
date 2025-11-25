import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // 👈 Oculta la franja roja DEBUG
      home: SimpleWebView(), // 👈 Pantalla principal de tu app
    );
  }
}

// ⬇️ ANTES era Stateless, ahora es Stateful para manejar navegación atrás
class SimpleWebView extends StatefulWidget {
  const SimpleWebView({super.key});

  @override
  State<SimpleWebView> createState() => _SimpleWebViewState();
}


class _SimpleWebViewState extends State<SimpleWebView> {
  
    //Declaramos un controlador para manejar el WebView
    late final WebViewController controller;

    @override
    void initState() {
    super.initState();

    // 👇 Se configura el WebView solo una vez
    controller = WebViewController()
    // Permite ejecutar JavaScript dentro de la web
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    // Limpia caché para evitar errores como ERR_CACHE_MISS
      ..clearCache()
    // Establece un user-agent como si fuera Google Chrome Android
    ..setUserAgent(
        "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 "
        "(KHTML, like Gecko) Chrome/119.0.0.0 Mobile Safari/537.36",
    )

    // Controla errores y navegación dentro del WebView
      ..setNavigationDelegate(
        NavigationDelegate(
          onWebResourceError: (error) {
            // Si ocurre un error de carga, vuelve a cargar tu página principal
            controller.loadRequest(
              Uri.parse("https://portal.csjhuanuco.gob.pe"),
            );
          },
        ),
    )
    // Carga inicial de tu página web
      ..loadRequest(
        Uri.parse("https://portal.csjhuanuco.gob.pe"),
    );
  }


    @override
    Widget build(BuildContext context) {
    return WillPopScope(
      // Intercepta el botón físico "Atrás"
      onWillPop: () async {
        // Si el WebView puede retroceder una página
        if (await controller.canGoBack()) {
          controller.goBack(); // 🔙 Retrocede dentro de la web
          return false; // No cerrar la app
        }
        return true; // Cierra la app si no hay más historial
      },

    child: Scaffold(
        body: SafeArea(
          // SafeArea evita que la app tape la barra de hora, señal y batería
          child: WebViewWidget(
            controller: controller, // 👈 El WebView usando tu controlador
          ),
        ),
      ),
    );
  }
}

//PARA CAMBIAR EL NOMBRE DE LA APP, ir a android/app/src/main/AndroidManifest.xml 
//y buscar en android:label=
//Despues de cambiar el nombre, poner el siguiente comando en la terminar:
//flutter clean
//flutter pub get
//flutter run

//PARA CAMBIAR EL ICONO DE LA APP
//PASO 1: INSTALAR EL PAQUETE flutter_launcher_icons: ^0.13.1 EN dev_dependencies:
//PASO 2: DESPUES DE ELLO FUERA DEL dev_dependencies: Y dependencies: PONER EL SIGUIENTE CODIGO:
//flutter_icons:
  //android: true
  //ios: true
  //image_path: "assets/icon.png"
//PASO 3: COLOCAR LA IMAGEN DEL ICONO EN LA CARPETA assets (CREARLA SI NO EXISTE)
//PASO 4: LA IMAGEN RECOMIENDA DE 513 X 513 PIXELES
//PASO 5: EJECUTAR EL SIGUIENTE COMANDO EN LA TERMINAL:
  //flutter pub get
  //flutter pub run flutter_launcher_icons


//PARA EXPORTAR EL APK
    //flutter build apk

//PARA EXPORTAR PARA IOS
    //SI TENEMOS UN SO WINDON NOSE VA PODER, PORQUE LO PROHIBE EL MISMO APPLE, YA
    //QUE DESDE UNA MAC RECIEN SE VA PODER, ADEMAS TENEMOS QUE DESCARGAR PROPIEDADES
    //DE SI MISMAS DE APPLE Y QUE SOLO MANEJAN ESOS COMANDO SU SO
    
