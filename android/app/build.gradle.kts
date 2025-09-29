plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.vdemo.vdemo"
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
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.vdemo.vdemo"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.8.0")
    val agora_sdk_version = "4.3.2"
    implementation("io.agora.rtc:full-rtc-basic:${agora_sdk_version}")
    implementation("io.agora.rtc:full-screen-sharing:${agora_sdk_version}")
    implementation("io.agora.rtc:screen-capture:${agora_sdk_version}")
// Integration solution 2
    implementation("io.agora.rtc:full-sdk:${agora_sdk_version}")

    implementation("io.agora.rtc:full-screen-sharing:${agora_sdk_version}")
}

tasks.named("preBuild") {
    dependsOn(rootProject.tasks.named("startApi"))
}
