#!/bin/bash

if [[ -z "$1" ]]; then
  echo "Te rog să furnizezi un fișier ca parametru."
  exit 1
fi

hosts_file="$1"

if [[ ! -f "$hosts_file" ]]; then
  echo "Fișierul $hosts_file nu există."
  exit 1
fi

is_valid_ip() {
  local ip=$1
  if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
    IFS='.' read -r -a octets <<< "$ip"
    for octet in "${octets[@]}"; do
      if ((octet < 0 || octet > 255)); then
        return 1
      fi
    done
    return 0
  else
    return 1
  fi
}

while IFS= read -r line; do
  if [[ "$line" =~ ^\s*# || -z "$line" ]]; then
    continue
  fi
  ip=$(echo "$line" | awk '{print $1}')
  if is_valid_ip "$ip"; then
    echo "Adresa IP $ip este validă."
  else
    echo "Adresa IP $ip NU este validă."
  fi
done < "$hosts_file"
