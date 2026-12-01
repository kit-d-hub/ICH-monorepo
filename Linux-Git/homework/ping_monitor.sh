#!/bin/bash

read -p "Введите адрес для пинга: " address

fail_count=0

while true
do
    if ping_result=$(LC_ALL=C ping -c 1 -W 1 "$address" 2>/dev/null)
    then
        fail_count=0

        ping_time=$(echo "$ping_result" | awk -F'/' '/^rtt/ { print $5 }')

        if [ "$(echo "$ping_time" | awk '{print ($1 > 100)}')" -eq 1 ]
        then
            echo "Внимание! Высокий пинг: $ping_time мс"
        fi
    else
        fail_count=$((fail_count + 1))

        if [ "$fail_count" -eq 3 ]
        then
            echo "Внимание! $address не отвечает 3 раза подряд"
        fi
    fi

    sleep 1
done
