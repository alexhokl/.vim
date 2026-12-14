-- Copy of the mason-org/mason-registry spec for netcoredbg 3.2.0-1092 with
-- macOS fixed: upstream no longer ships netcoredbg-osx-amd64.tar.gz, only
-- netcoredbg-osx-arm64.zip (same netcoredbg/ layout), so the upstream recipe
-- fails with HTTP 404 on macOS.
return {
  name = "netcoredbg",
  description = "NetCoreDbg is a managed code debugger with MI interface for CoreCLR.",
  homepage = "https://github.com/Samsung/netcoredbg",
  licenses = { "MIT" },
  languages = { ".NET", "C#", "F#" },
  categories = { "DAP" },
  source = {
    id = "pkg:github/Samsung/netcoredbg@3.2.0-1092",
    asset = {
      {
        target = "darwin_arm64",
        file = "netcoredbg-osx-arm64.zip:libexec/",
        bin = "exec:libexec/netcoredbg/netcoredbg",
      },
      {
        target = "linux_arm64_gnu",
        file = "netcoredbg-linux-arm64.tar.gz:libexec/",
        bin = "exec:libexec/netcoredbg/netcoredbg",
      },
      {
        target = "linux_x64_gnu",
        file = "netcoredbg-linux-amd64.tar.gz:libexec/",
        bin = "exec:libexec/netcoredbg/netcoredbg",
      },
      {
        target = "win_x64",
        file = "netcoredbg-win64.zip",
        bin = "netcoredbg/netcoredbg.exe",
      },
    },
  },
  bin = {
    netcoredbg = "{{source.asset.bin}}",
  },
}
