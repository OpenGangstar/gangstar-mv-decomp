
#!/usr/bin/env bash
set -euo pipefail

destination="$(realpath -m "$1")"
mkdir -p "$destination"
archive="$(mktemp)"
trap 'rm -f "$archive"' EXIT
curl --fail --silent --show-error --location --retry 3 \
    https://dl.google.com/android/ndk/android-ndk-r4b-linux-x86.zip -o "$archive"
printf '%s  %s\n' \
    3c0b402f2d433aca3d9efd069f094541054cd8da2c32fd084a1015140a2ed982 "$archive" \
    | sha256sum --check >&2
unzip -oq "$archive" \
    'android-ndk-r4b/build/prebuilt/linux-x86/arm-eabi-4.4.0/*' \
    'android-ndk-r4b/build/platforms/android-8/arch-arm/usr/lib/*.so' \
    -d "$destination"
printf '%s\n' "$destination/android-ndk-r4b/build/prebuilt/linux-x86/arm-eabi-4.4.0/bin"
