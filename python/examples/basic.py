"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_software_licenses import ApiError, SoftwareLicenses


def main() -> None:
    client = SoftwareLicenses()
    try:
        print(client.services.service())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
