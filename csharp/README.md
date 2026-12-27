# HiTechCloud Software Licenses — .NET SDK

NuGet package: `HiTechCloud.SoftwareLicenses` (.NET 8).

```csharp
using HiTechCloud.SoftwareLicenses;

var client = new SoftwareLicensesClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.SoftwareLicenses.Tests`. See the repository [README](../README.md) for the full guide.
