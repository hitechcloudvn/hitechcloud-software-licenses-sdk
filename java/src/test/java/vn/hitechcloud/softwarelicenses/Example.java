// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
package vn.hitechcloud.softwarelicenses;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        SoftwareLicensesClient client = SoftwareLicensesClient.fromEnvironment();
        try {
            System.out.println(client.services().service());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
