// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-software-licenses-kotlin:0.2.0.
package vn.hitechcloud.kotlin.softwarelicenses.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.softwarelicenses.ApiException
import vn.hitechcloud.kotlin.softwarelicenses.SoftwareLicenses

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = SoftwareLicenses()
        try {
            val result = client.services.service()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
