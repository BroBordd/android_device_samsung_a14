#!/bin/bash
# Usage: ./extract-files.sh [adb | /path/to/extracted/vendor_dump_root]
set -e
DEVICE=a14
VENDOR=samsung
MY_DIR="${BASH_SOURCE%/*}"; [[ ! -d "${MY_DIR}" ]] && MY_DIR="${PWD}"
ANDROID_ROOT="${MY_DIR}/../../.."
HELPER="${ANDROID_ROOT}/tools/extract-utils/extract_utils.sh"
[ -f "${HELPER}" ] || { echo "Unable to find helper: ${HELPER}"; exit 1; }
source "${HELPER}"
KANG=; SECTION=
while [ "$#" -gt 0 ]; do
  case "$1" in -n|--no-cleanup) CLEAN_VENDOR=false ;; -k|--kang) KANG="--kang" ;; -s|--section) SECTION="$2"; shift ;; *) SRC="$1" ;; esac
  shift
done
[ -z "${SRC}" ] && SRC=adb
setup_vendor "${DEVICE}" "${VENDOR}" "${ANDROID_ROOT}" false "${CLEAN_VENDOR}"
extract "${MY_DIR}/proprietary-files.txt" "${SRC}" ${KANG} --section "${SECTION}"
"${MY_DIR}/setup-makefiles.sh"
