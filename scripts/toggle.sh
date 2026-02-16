#!/bin/bash

if pgrep -x openvpn > /dev/null; then
  ./scripts/disconnect.sh
else
  ./scripts/connect.sh
fi
