#!/bin/bash

export SteamDeck=""
unset SteamDeck

create_relative_symlink () {
    local -r target=$1
    local -r symlink="dbfa/base/wads/$2"
    LD_PRELOAD="" mkdir -p "$(LD_PRELOAD="" dirname "$symlink")"
    LD_PRELOAD="" ln -rsf "$target" "$symlink"
}

LD_PRELOAD="" find rerelease -type f -name *.wad ! -name masterlevels.wad  | while LD_PRELOAD="" read -r file_name ; do
    link_file_name="$file_name" | sed "s/.*\///"
    create_relative_symlink "$file_name" "$link_file_name"
done

LD_PRELOAD="" mkdir dbfa/base/wads/master
LD_PRELOAD="" find base/master/wads -type f  | while LD_PRELOAD="" read -r file_name ; do
    link_file_name="$file_name" | sed "s/.*\///"
    create_relative_symlink "$file_name" "master/$link_file_name"
done

LD_PRELOAD="" cp -rfv dbfa/updatedbase/* dbfa/base

cd dbfa

LD_PRELOAD="" mkdir lib
LD_PRELOAD="" ln -rsf ./open-platform/linux64/OpenPlatformx86_64.so ./base/OpenPlatformx86_64.so
LD_PRELOAD="" ln -rsf ./open-platform/linux64/OpenPlatformx86_64.so ./lib
LD_PRELOAD="" ln -rsf ./open-platform/linux64/libsteam_api.so ./lib
LD_PRELOAD="" ln -rsf ./steam_appid.txt ./lib

LD_LIBRARY_PATH=./lib ./DoomBFA "$@"
