import java.io.FileInputStream
import java.util.Properties
import org.gradle.api.GradleException
import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
val isReleaseBuildRequested = gradle.startParameter.taskNames.any {
    it.contains("release", ignoreCase = true)
}

if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { keystoreProperties.load(it) }
} else if (isReleaseBuildRequested) {
    throw GradleException(
        "Missing android/key.properties. Release builds require PKCS12 release signing credentials."
    )
}

val releaseKeyAlias = keystoreProperties.getProperty("keyAlias")?.trim()
val releaseKeyPassword = keystoreProperties.getProperty("keyPassword")
val releaseStorePassword = keystoreProperties.getProperty("storePassword")
val releaseStoreFilePath = keystoreProperties.getProperty("storeFile")?.trim()
val releaseStoreType = keystoreProperties
    .getProperty("storeType")
    ?.trim()
    ?.takeUnless { it.isEmpty() }
    ?: "PKCS12"
val releaseStoreFile = if (!releaseStoreFilePath.isNullOrEmpty()) {
    file(releaseStoreFilePath)
} else {
    null
}

if (isReleaseBuildRequested) {
    val missing = mutableListOf<String>()
    if (releaseKeyAlias.isNullOrEmpty()) missing.add("keyAlias")
    if (releaseKeyPassword.isNullOrEmpty()) missing.add("keyPassword")
    if (releaseStorePassword.isNullOrEmpty()) missing.add("storePassword")
    if (releaseStoreFilePath.isNullOrEmpty()) missing.add("storeFile")
    if (missing.isNotEmpty()) {
        throw GradleException(
            "Incomplete android/key.properties. Missing required properties: ${missing.joinToString(", ")}."
        )
    }
    if (releaseStoreFile == null || !releaseStoreFile.exists()) {
        throw GradleException(
            "Release keystore not found at: ${releaseStoreFile?.absolutePath ?: releaseStoreFilePath}."
        )
    }
    if (!releaseStoreType.equals("PKCS12", ignoreCase = true)) {
        throw GradleException(
            "Unsupported release storeType '$releaseStoreType'. Expected 'PKCS12'."
        )
    }
}

android {
    namespace = "com.bootscreen.sakinah"
    compileSdk = flutter.compileSdkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.bootscreen.sakinah"
        minSdk = 23
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keystorePropertiesFile.exists() &&
            !releaseKeyAlias.isNullOrEmpty() &&
            !releaseKeyPassword.isNullOrEmpty() &&
            !releaseStorePassword.isNullOrEmpty() &&
            releaseStoreFile != null &&
            releaseStoreFile.exists()
        ) {
            create("release") {
                keyAlias = releaseKeyAlias
                keyPassword = releaseKeyPassword
                storeFile = releaseStoreFile
                storePassword = releaseStorePassword
                storeType = "PKCS12"
            }
        }
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = false
            isShrinkResources = false
            signingConfig = signingConfigs.findByName("release")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_17)
    }
}

flutter {
    source = "../.."
}
