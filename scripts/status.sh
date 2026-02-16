#!/bin/bash

if pgrep -x openvpn > /dev/null; then
  echo "✅ VPN is connected"
else
  echo "❌ VPN is disconnected"
fi
