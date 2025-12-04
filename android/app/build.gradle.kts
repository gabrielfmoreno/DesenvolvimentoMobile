plugins {
    id("com.android.application")
    id("kotlin-android")
    // O plugin Flutter é aplicado após Android e Kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.final_mob"
    compileSdk = 36  // ⚡ Ajustado para 36 para compatibilidade com plugins

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.final_mob"
        minSdk = flutter.minSdkVersion
        targetSdk = 36  // ⚡ Ajustado para 36
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
