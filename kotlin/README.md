# HiTechCloud Software Licenses — Kotlin SDK

Kotlin client for JVM 8+ and Android (minSdk 21+): coroutines (`suspend` functions), `kotlinx.serialization` JSON, OkHttp.
Coordinates: `vn.hitechcloud:hitechcloud-software-licenses-kotlin:0.2.1`, package `vn.hitechcloud.kotlin.softwarelicenses`.

## Install

GitHub Packages (published by the release workflow; GitHub requires a token with `read:packages` even for public packages):

```kotlin
repositories {
    mavenCentral()
    maven {
        url = uri("https://maven.pkg.github.com/hitechcloudvn/hitechcloud-software-licenses-sdk")
        credentials {
            username = providers.gradleProperty("gpr.user").orNull ?: System.getenv("GITHUB_ACTOR")
            password = providers.gradleProperty("gpr.key").orNull ?: System.getenv("GITHUB_TOKEN")
        }
    }
}

dependencies {
    implementation("vn.hitechcloud:hitechcloud-software-licenses-kotlin:0.2.1")
}
```

Maven Central (once publishing is switched on): `implementation("vn.hitechcloud:hitechcloud-software-licenses-kotlin:0.2.1")` with `mavenCentral()` only. Each [GitHub release](https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/releases) also carries the jar.

## Quick start

```kotlin
import vn.hitechcloud.kotlin.softwarelicenses.SoftwareLicenses
import vn.hitechcloud.kotlin.softwarelicenses.ClientOptions
import vn.hitechcloud.kotlin.softwarelicenses.ApiException

suspend fun main() {
    val client = SoftwareLicenses(ClientOptions(apiKey = System.getenv("HITECHCLOUD_TOKEN")))
    try {
        val result = client.services.service()
        println(result)
    } catch (e: ApiException) {
        println("HTTP ${e.status} ${e.code}: ${e.message}")
    }
}
```

`ClientOptions()` with no arguments reads `HITECHCLOUD_*` from the environment. Endpoint methods are grouped by resource (`client.<group>.<method>(pathParams..., params = mapOf(...))`) and return `JsonElement` (or `ByteArray` / `String` for binary and text endpoints). Use `client.request(method, path, RequestOptions(...))` for any other path. On Android, call the client from a coroutine (`lifecycleScope`, `viewModelScope`); share one client per app.

Errors: `ApiException` with `status`, `code`, `message`, `body`, `headers`; subclasses `AuthenticationException` (401), `PermissionDeniedException` (403), `NotFoundException` (404), `ConflictException` (409), `ValidationException` (400/422), `RateLimitException` (429, `retryAfter`), `ServerException` (5xx), `NetworkException` / `RequestTimeoutException`, `ConfigurationException`.

Example: [`examples/BasicExample.kt`](examples/BasicExample.kt). Build and test (needs Gradle 8 and JDK 17+): `gradle build`. See the repository [README](../README.md) for the full guide.
