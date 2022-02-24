import org.json.JSONObject

allprojects {
    group = "com.github.wordpress-mobile"
}

plugins {
    id("com.android.library") apply false
    id("maven-publish")
}

subprojects {
    apply { plugin("maven-publish") }

    afterEvaluate {
        publishing {
            publications {
                create<MavenPublication>(name) {
                    val defaultArtifacts = configurations.getByName("default").artifacts
                    val defaultArtifact = defaultArtifacts.getFiles().getSingleFile()
                    artifact(defaultArtifact)
                }
            }
        }
    }
}