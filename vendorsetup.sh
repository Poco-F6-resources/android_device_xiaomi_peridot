#!/bin/bash

# Define colour codes
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
CYAN="\033[0;36m"
NC="\033[0m" # No Color

fatal() {
    echo -e "${RED}[FATAL] $1${NC}"
    return 1
}

info() {
    echo -e "${CYAN}$1${NC}"
}

success() {
    echo -e "${GREEN}$1${NC}"
}

warn() {
    echo -e "${YELLOW}$1${NC}"
}

info "Cloning All resources"

# Vendor
info "Cloning vendor tree"
git clone -b 17 --depth 1 https://github.com/Poco-F6-resources/android_vendor_xiaomi_peridot.git vendor/xiaomi/peridot || fatal "Vendor tree clone failed!"

# Kernel sources
info "Cloning Kernel sources"
info "Cloning Main Kernel"
git clone -b master --depth 1 https://github.com/Poco-F6-resources/android_kernel_xiaomi_sm8635.git kernel/xiaomi/sm8635 || fatal "Kernel source clone failed!"

# Kernel Modules
warn "Cleaning kernel modules directory"
rm -rf kernel/xiaomi/sm8635-modules
info "Cloning kernel modules"
git clone -b master https://github.com/Poco-F6-resources/android_kernel_xiaomi_sm8635-modules.git kernel/xiaomi/sm8635-modules || fatal "Kernel modules clone failed!"

# Kernel Device-Trees
warn "Cleaning kernel devicetrees directory"
rm -rf kernel/xiaomi/sm8635-devicetrees
info "Cloning kernel devicetrees"
git clone -b master https://github.com/Poco-F6-resources/android_kernel_xiaomi_sm8635-devicetrees.git kernel/xiaomi/sm8635-devicetrees || fatal "Kernel devicetrees clone failed!"

# Dolby
info "Cloning Moto Dolby"
warn "Cleaning Old Dolby repo"
git clone -b peridot https://github.com/Poco-F6-resources/vendor_dolby.git vendor/dolby || fatal "Dolby clone failed"

# Hardware xiaomi
info "Cloning hardware xiaomi from Poco-F6-resources Branch 17"
warn "Cleaning hardware/xiaomi directory"
rm -rf hardware/xiaomi
git clone -b 17 git@github.com:Poco-F6-resources/hardware_xiaomi.git hardware/xiaomi || fatal "Hardware xiaomi clone failed!"

# GameBar
info "Cloning GameBar from Kenway"
warn "Cleaning up old packages/apps/GameBar directory"
rm -rf packages/apps/GameBar
git clone -b lineage-24.0 https://github.com/kenway214/packages_apps_GameBar.git packages/apps/GameBar || fatal "GameBar clone failed!"

# Parts
info "Cloning Parts from Lab"
git clone -b inf git@github.com:peridot-lab/packages_apps_XiaomiParts.git packages/apps/XiaomiParts || fatal "XiaomiParts clone failed"

# NotGameTurbo
info "Cloning NotGameTurbo"
warn "Cleaning packages/apps/NotGameTurbo"
rm -rf packages/apps/NotGameTurbo
git clone -b seventeen https://github.com/Poco-F6-resources/android_packages_apps_NotGameTurbo.git packages/apps/NotGameTurbo || fatal "NotGameTurbo clone failed!"

# Revanced
info "Cloning Revanced"
git clone -b 17.2 git@github.com:Poco-F6-resources/vendor_revanced.git vendor/revanced || fatal "Revanced clone failed!"

# Mi Cam
info "Cloning Leica Mi Cam"
info "Cloning Miuicamera vendor"
git clone -b lineage-24.0 https://github.com/Poco-F6-resources/vendor_xiaomi_peridot-miuicamera.git vendor/xiaomi/peridot-miuicamera || fatal "Vendor miuicamera clone failed!"

info "Cloning Miuicamera device"
git clone -b 17 --depth 1 https://github.com/Poco-F6-resources/android_device_xiaomi_peridot-miuicamera.git device/xiaomi/peridot-miuicamera || fatal "Device miuicamera clone failed!"

# Keys
info "Cloning your keys inf-keys"
git clone -b 16 git@github.com:ProjectInfinity-X/vendor_infinity-priv_keys.git vendor/infinity-priv/keys
success "All resources cloned successfully!"

return 0
