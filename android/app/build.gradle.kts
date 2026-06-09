import org.jetbrains.kotlin.gradle.dsl.JvmTarget
import com.android.build.api.dsl.ApplicationExtension

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

// Заменяем устаревший блок android { ... } на новый формат AGP 9.0+
configure<ApplicationExtension> {
    namespace = "com.healthtracker.health_tracker"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        // Включаем поддержку десахаризации внутри конфигурации сборки Android
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        applicationId = "com.healthtracker.health_tracker"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

// Современная настройка таргета компилятора Kotlin
kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_17)
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Библиотека десахаризации для поддержки Java 8+ API
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
