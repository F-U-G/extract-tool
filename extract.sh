#!/bin/bash

declare -A extract_types=(["zip"]="unzip" ["rar"]="unrar x" ["7z"]="7za x") # add other types here

# loop over file types
for type in "${!extract_types[@]}"
do
  # check if there are any files of that type, skips that file type if not
  if compgen -G "*.$type" > /dev/null 
  then
  # loop over files of that type
    for file in *.$type
    do
      dirname=`echo $file | sed "s/\.${type}$//"`
      if mkdir "$dirname"
      then
        if cd "$dirname"
        then
          #unzip in dir
          ${extract_types[$type]} ../"$file"
          cd ..
          rm -f "${file}"
        else
          echo "Could not extract $file, cd failed"
        fi
      else
        echo "Could not extract $file, mkdir failed"
      fi
    done
  fi
done
