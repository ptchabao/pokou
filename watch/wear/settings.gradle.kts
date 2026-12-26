// Pokou pour Wear OS — l'application montre, compagnon du téléphone.
// Projet Gradle À PART de mobile/android : la montre n'embarque ni Flutter
// ni les greffons du téléphone. Voir docs/montres.md.
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "PokouWear"
include(":app")
