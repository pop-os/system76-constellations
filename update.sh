#!/usr/bin/env bash

set -e

if [ ! -d "$1" ]
then
    echo "$0 [path/to/cosmic-constellations]" >&2
    exit 1
fi

rev="$(git rev-parse HEAD)"
dir="$(realpath "$1")"

for metainfo in */*/*.metainfo.xml
do

path="$(dirname "${metainfo}")"
author_id="$(dirname "${path}")"
case "${author_id}" in
"SethStormR")
    author_name="Seth Storm Rosenaa"
    ;;
"maria-komarova")
    author_name="Maria Komarova"
    ;;
*)
    author_name="${author_id}"
    ;;
esac

name="$(basename "${path}")"
id="com.system76.constellations.${author_id}.${name}"

mkdir -p "${dir}/bundle/${id}"
cat > "${dir}/bundle/${id}/${id}.xml" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<bundle id="${id}">
  <source type="git"
          url="https://github.com/pop-os/system76-constellations.git"
          commit="${rev}"
          path="${path}"/>
  <developer id="com.system76.${author_id}">
    <name>${author_name} for System76</name>
  </developer>
  <project_license>GPL-3.0-or-later AND CC-BY-SA-4.0</project_license>
  <metadata_license>CC0-1.0</metadata_license>
</bundle>
EOF

done
