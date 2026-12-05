import groovy.json.JsonSlurper

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

// Your settings, from harkstar.json at the project's root (copy harkstar.example.json). Harkstar's
// library starts natively, before any Dart runs, so it reads them from the AndroidManifest.
@Suppress("UNCHECKED_CAST")
val harkstar = rootProject.file("../harkstar.json").takeIf { it.exists() }
    ?.let { JsonSlurper().parse(it) as Map<String, Any?> }
    ?: throw GradleException("harkstar.json is missing: copy harkstar.example.json and add your key (see README.md).")
fun setting(name: String, default: String = "") = (harkstar[name] as String?)?.trim().orEmpty().ifEmpty { default }

android {
    namespace = "com.example.harkstar_shop"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // The package name your Firebase Android app is registered with.
        applicationId = setting("bundleId", "com.example.harkstarshop")
        // Harkstar needs Android 7.0 (API 24) or later.
        minSdk = maxOf(24, flutter.minSdkVersion)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["harkstarApiKey"] = setting("apiKey")
        manifestPlaceholders["harkstarEndpoint"] = setting("endpoint")
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
