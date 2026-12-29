# homebrew-tap

This is the repository for Crisp [Homebrew](http://brew.sh/) packages.

## Available packages

### Casks (apps)

| Package       | Description                                            |
| ------------- | ------------------------------------------------------ |
| kvrocks       | kvrocks Redis-compatible server                        |
| bloom         | Bloom API cache server                                 |
| constellation | Constellation Geo-DNS server                           |
| vigil         | Vigil status page                                      |
| githttp-fs    | Git content management database served over HTTP       |
| raider        | Raider affiliate dashboard                             |

- Install using `brew install --cask crisp-oss/tap/<package>`.
- You may need to whitelist the installed binary: `xattr -d com.apple.quarantine /opt/homebrew/bin/<package>` (since we sign binaries, but we do not notarize them, they may trigger Gatekeeper on recent macOS systems)

## Build procedure

⚠️ **All those procedures are for `macos` on `aarch64` only!**

### Build `kvrocks`

```sh
# Install kvrocks build dependencies
brew install git cmake autoconf automake libtool openssl

# Clone kvrocks and checkout the target version
git clone https://github.com/apache/kvrocks.git
git checkout vx.x.x

# Apply our own patches for kvrocks
git apply /path/to/homebrew-tap/Patches/kvrocks/kvrocks-reduce-idle-polling-cpu.patch

# Build it locally
./x.py build
strip ./build/kvrocks

# The binary is: ./build/kvrocks
```

### Build all Rust projects

```sh
# Pull the target project locally
git clone git@github.com:valeriansaliou/{project}.git

# Build it for release
cd ./{project}
cargo build --release

# The binary is: ./target/release/{project}
```

## Release instructions

_ℹ️ Those instructions are for the Crisp team only. Disregard them if you are just using this tap._

For all projects that are built and that you wish to release:

1. Create a Zip archive of: `./{project}` with: `zip -rj {project}-x.x.x-macos-aarch64.zip ./{project}`
2. Upload it to: https://github.com/crisp-oss/homebrew-tap/releases/tag/{project}
3. Update `version` and `sha256` stanzas in: `Casks/{project}.rb`
  * 👉 You can calculate the checksum with: `shasum --algorithm 256 {project}-x.x.x-macos-aarch64.zip`
4. Commit and you are done
