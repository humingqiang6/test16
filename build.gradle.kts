plugins {
    kotlin("jvm") version "2.2.20"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.10.1")
    // 注释掉Ktor依赖，因为我们要使用Java内置的网络功能
    // implementation("io.ktor:ktor-client-core:3.0.3")
    // implementation("io.ktor:ktor-client-cio:3.0.3")
}

application {
    mainClass.set("MainKt")
}