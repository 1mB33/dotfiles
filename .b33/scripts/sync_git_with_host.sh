#!/bin/bash

if [[ ! -d ".b33"  ||
      ! -d ".git"  || 
      $(pwd) = "$HOME" ]]; then
    echo We are not at root directory, execute the script from the root of the repository
    exit 1
fi

echo Syncing...
sync_list=()

echo Syncing github repo...
git pull

echo Gathering...
# mapfile file_list < <(find . -not -path "*git*")
sync_list=()
while IFS= read -r -d '' file; do
  sync_list+=("${file#./}")
done < <(find . -not -path '*git*' -type f -print0)

echo "Syncing files from the list [ ${sync_list[*]} ]"
echo
echo The script is going to copy files from host to repository
echo "HOST -> REPOSITORY"
contiune_flag=
read -r -p "Continue? [Y/n] " contiune_flag

if [[ $contiune_flag = "y" || $contiune_flag = "Y" ]]; then
    for f in "${sync_list[@]}"
    do
        f_home=$(printf "$HOME/%s" "$f")
        echo "$f_home -- $f"
        cp "$(printf "$HOME/%s" "$f")" "$f"
    done
    
    echo Synced
else
    echo Not synced
fi
