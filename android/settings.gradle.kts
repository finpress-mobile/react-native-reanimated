pluginManagement {
    val agpVersion = "7.1.1"
    val downloadVersion = "4.1.2"
    val spotlessVersion = "5.15.0"

    plugins {
        id("com.android.library") version agpVersion
        id("de.undercouch.download") version downloadVersion
        id("com.diffplug.gradle.spotless") version spotlessVersion
    }
    repositories {
        gradlePluginPortal()
        google()
    }
}
