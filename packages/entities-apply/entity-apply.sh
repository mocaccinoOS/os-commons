#!/bin/sh

entity_name="$1"

if [ -d "/etc/entities/$entity_name/group/" ]; then
    if [ ! -e /etc/group ]; then
        touch /etc/group
    fi
    for filename in $(ls /etc/entities/$entity_name/group); do
        entities apply -f /etc/group --safe=true /etc/entities/$entity_name/group/$filename
    done
fi

if [ -d "/etc/entities/$entity_name/passwd/" ]; then
    if [ ! -e /etc/passwd ]; then
        touch /etc/passwd
    fi
    for filename in $(ls /etc/entities/$entity_name/passwd); do
        entities apply -f /etc/passwd --safe=true /etc/entities/$entity_name/passwd/$filename
    done
    if command -v pwconv >/dev/null 2>&1 && [ -e /etc/shadow ]; then
        pwconv || echo "entity-apply: warning: pwconv failed" >&2
    fi
fi
