import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties().apply {
    if (keystorePropertiesFile.exists()) {
        keystorePropertiesFile.inputStream().use { load(it) }
    }
}
val signingKeys = listOf("storeFile", "storePassword", "keyAlias", "keyPassword")
val missingSigningKeys = signingKeys.filter {
    keystoreProperties.getProperty(it).isNullOrBlank()
}
val releaseStoreFile = keystoreProperties.getProperty("storeFile")
    ?.trim()
    ?.takeIf { it.isNotEmpty() }
    ?.let { file(it.replaceFirst(Regex("^~(?=/)"), System.getProperty("user.home"))) }
val releaseSigningProblem = when {
    !keystorePropertiesFile.exists() ->
        "android/key.properties not found"
    missingSigningKeys.isNotEmpty() ->
        "android/key.properties is missing ${missingSigningKeys.joinToString()}"
    releaseStoreFile?.isFile != true ->
        "keystore not found at ${releaseStoreFile?.path}"
    else -> null
}

android {
    namespace = "com.upfler.app"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.upfler.app"
        minSdk = 24
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (releaseSigningProblem == null) {
            create("release") {
                storeFile = releaseStoreFile
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"))
            ndk {
                debugSymbolLevel = "SYMBOL_TABLE"
            }
        }
    }

    packaging {
        jniLibs {
            useLegacyPackaging = false
        }
    }
}

gradle.taskGraph.whenReady {
    val releaseTasks = allTasks.filter {
        it.project == project && it.name.contains("Release") &&
            (it.name.startsWith("package") || it.name.startsWith("sign") ||
                it.name.startsWith("bundle") || it.name.startsWith("assemble"))
    }
    if (releaseSigningProblem != null && releaseTasks.isNotEmpty()) {
        throw GradleException(
            "Release signing is not configured: $releaseSigningProblem. " +
                "Create android/key.properties with storeFile, storePassword, keyAlias and keyPassword.",
        )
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
