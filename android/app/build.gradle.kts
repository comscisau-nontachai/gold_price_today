import java.io.File
import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystorePropertiesFile: File? = rootProject.file("local.properties")
    .takeIf { it.exists() }
    ?: file("local.properties").takeIf { it.exists() }

val keystoreProperties = Properties()
if (keystorePropertiesFile != null) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
}

val admobAppId = keystoreProperties.getProperty("ADMOB_APP_ID")
    ?.takeIf { it.isNotBlank() }
    ?: error("ADMOB_APP_ID is required in android/local.properties")

android {
    namespace = "com.startwithn.goldpricetoday"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        manifestPlaceholders["ADMOB_APP_ID"] = admobAppId
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.startwithn.goldpricetoday"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Add signingConfigs for release using key.properties (if present)
    signingConfigs {
        create("release") {
            if (keystorePropertiesFile != null) {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = if(keystorePropertiesFile != null){
                signingConfigs.getByName("release")
            }else{
                signingConfigs.getByName("debug")
                
            }
        }
    }
}

flutter {
    source = "../.."
}
