#!/bin/bash
# LineageOS-style (extract_utils.sh). Newer branches may use extract_utils.py; adjust if so.
set -e
DEVICE=a14
VENDOR=samsung
MY_DIR="${BASH_SOURCE%/*}"; [[ ! -d "${MY_DIR}" ]] && MY_DIR="${PWD}"
ANDROID_ROOT="${MY_DIR}/../../.."
HELPER="${ANDROID_ROOT}/tools/extract-utils/extract_utils.sh"
[ -f "${HELPER}" ] || { echo "Unable to find helper: ${HELPER}"; exit 1; }
source "${HELPER}"
setup_vendor "${DEVICE}" "${VENDOR}" "${ANDROID_ROOT}"
write_makefiles "${MY_DIR}/proprietary-files.txt" true
write_footers
