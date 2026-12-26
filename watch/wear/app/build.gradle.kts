import java.util.Properties

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

// Même règle que le téléphone : la clé de release vit hors du dépôt, décrite
// par watch/wear/key.properties (ignoré par git). La montre DOIT être signée
// avec la même clé que le téléphone : la Data Layer n'appaire que deux
// applications de même identifiant ET de même signature.
val keystoreProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val hasReleaseKeystore = keystoreProperties.getProperty("storeFile") != null

android {
    // L'espace de noms du code (classe R) est distinct ; l'IDENTIFIANT de
    // l'application, lui, est celui du téléphone — la Data Layer l'exige.
    namespace = "com.pokou.pokou.wear"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.pokou.pokou"
        // Wear OS 3 et suivants (API 30).
        minSdk = 30
        targetSdk = 35
        // Le Play Store range téléphone et montre sous la même fiche, avec
        // des versionCode DISTINCTS : 2 000 000 + celui du téléphone.
        versionCode = 2_000_083
        versionName = "1.42.0"
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            if (hasReleaseKeystore) {
                signingConfig = signingConfigs.getByName("release")
            } else {
                logger.warn(
                    "\n⚠️  Pokou Wear: key.properties absent — build release signé avec les " +
                        "clés de DEBUG. NE PAS DISTRIBUER ce binaire.\n"
                )
                signingConfig = signingConfigs.getByName("debug")
            }
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildFeatures {
        compose = true
    }
}

dependencies {
    val composeBom = platform("androidx.compose:compose-bom:2024.12.01")
    implementation(composeBom)
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.ui:ui-tooling-preview")
    debugImplementation("androidx.compose.ui:ui-tooling")

    // Compose for Wear OS : listes à défilement par la couronne, écrans ronds
    // et carrés, navigation par balayage.
    implementation("androidx.wear.compose:compose-material:1.4.1")
    implementation("androidx.wear.compose:compose-foundation:1.4.1")
    implementation("androidx.wear.compose:compose-navigation:1.4.1")
    // La saisie du système (dictée, clavier, emoji) pour répondre.
    implementation("androidx.wear:wear-input:1.2.0")

    implementation("androidx.activity:activity-compose:1.9.3")
    // Play services tire un androidx.fragment trop ancien pour les
    // ActivityResult (permission de notification) : on le remonte.
    implementation("androidx.fragment:fragment:1.8.5")
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.8.7")

    // La Data Layer — la liaison chiffrée montre ↔ téléphone.
    implementation("com.google.android.gms:play-services-wearable:19.0.0")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-play-services:1.9.0")
}
