#!/bin/bash
#
# Copyright (C) 2026 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# Extracts the wt89537 blobs. Unlike a normal LineageOS device, this phone has no
# adb-accessible "stock ROM" that we can pull from, so the default source is a
# local dump root prepared from dump/system.img:
#
#   dump_root/system/...   -> the /system partition contents
#   dump_root/vendor/...   -> same contents (legacy /vendor == /system/vendor)
#
# Usage:
#   ./extract-files.sh [<dump_root>]
#

set -e

DEVICE=wt89537
VENDOR=cmcc

# Load extract_utils and do some sanity checks
MY_DIR="${BASH_SOURCE%/*}"
if [[ ! -d "$MY_DIR" ]]; then MY_DIR="$PWD"; fi

CM_ROOT="$MY_DIR"/../../..

HELPER="$CM_ROOT"/vendor/cm/build/tools/extract_utils.sh
if [ ! -f "$HELPER" ]; then
    echo "Unable to find helper script at $HELPER"
    exit 1
fi
. "$HELPER"

# Default to sanitizing the vendor folder before extraction
CLEAN_VENDOR=true

while [ "$1" != "" ]; do
    case $1 in
        -n | --no-cleanup )     CLEAN_VENDOR=false
                                ;;
        -s | --section )        shift
                                SECTION=$1
                                CLEAN_VENDOR=false
                                ;;
        * )                     SRC=$1
                                ;;
    esac
    shift
done

if [ -z "${SRC:-}" ]; then
    SRC=/home/ds/port/dump_root
fi

# Initialize the helper
setup_vendor "$DEVICE" "$VENDOR" "$CM_ROOT" false "$CLEAN_VENDOR"

extract "$MY_DIR"/wt89537-files.txt "$SRC" "$SECTION"
extract "$MY_DIR"/wt89537-files-qc.txt "$SRC" "$SECTION"

"$MY_DIR"/setup-makefiles.sh
