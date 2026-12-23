#!/usr/bin/env bash
# IT-Tech branding: built-in server, public key and app name.
# libs/hbb_common is a git submodule, so it is patched at build time instead of committed.
set -euo pipefail

SERVER="rdgate.it-tech.gr"
KEY="PkQRlc4Gt1nn57GFEilepViONobJdhSWMnnFdgekcUk="
APP_NAME="IT-Tech Remote"

CFG="libs/hbb_common/src/config.rs"

sed -i -E "s|^pub const RENDEZVOUS_SERVERS: &\[&str\] = &\[.*\];|pub const RENDEZVOUS_SERVERS: \&[\&str] = \&[\"${SERVER}\"];|" "$CFG"
sed -i -E "s|^pub const RS_PUB_KEY: &str = \".*\";|pub const RS_PUB_KEY: \&str = \"${KEY}\";|" "$CFG"
sed -i -E "s|pub static ref APP_NAME: RwLock<String> = RwLock::new\(\"RustDesk\".to_owned\(\)\);|pub static ref APP_NAME: RwLock<String> = RwLock::new(\"${APP_NAME}\".to_owned());|" "$CFG"

# Fail the build if any replacement did not happen.
grep -F "pub const RENDEZVOUS_SERVERS: &[&str] = &[\"${SERVER}\"];" "$CFG"
grep -F "pub const RS_PUB_KEY: &str = \"${KEY}\";" "$CFG"
grep -F "RwLock::new(\"${APP_NAME}\".to_owned())" "$CFG"

# Flutter assets are git-ignored (*png), so they are kept in itech/ and copied in here.
cp itech/assets/logo.png flutter/assets/logo.png
cp itech/assets/icon.png flutter/assets/icon.png
echo "IT-Tech branding applied."
