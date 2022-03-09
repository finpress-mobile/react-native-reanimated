pluginManagement {
    val agpVersion = "7.1.1"
    val downloadVersion = "4.0.4"

    plugins {
        id("com.android.library") version agpVersion
        id("de.undercouch.download") version downloadVersion
    }
    repositories {
        gradlePluginPortal()
        google()
    }
}
