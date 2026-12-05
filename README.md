# Región Latina Radio (Android)

Es: App Android de la radio Región Latina: reproductor en vivo, mensaje de bienvenida, reflexiones, títulos hablados, parrilla y accesibilidad para lectores de pantalla.
En: Android app for Región Latina radio: live player, welcome message, reflections, spoken titles, schedule and screen reader accessibility.

- Package: com.regionlatina.radio, minSdk 29, targetSdk 34
- Stream: http://jcbroadcast.org:8000/regionlatina
- Format: apktool project (smali + resources), not Java/Kotlin source; the original source was lost.

Build: `java -jar apktool.jar b . -o app.apk`, then sign with your own keystore (apksigner or uber-apk-signer). No keys are included.
