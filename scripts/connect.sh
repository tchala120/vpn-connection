#!/bin/bash

AUTH_FILE="src/vpn-auth.txt"
AUTH_STATE="playwright/.auth/user.json"

# shellcheck source=/dev/null
source .env

# --- Helpers ---

retrieve_vpn_credentials() {
  echo "🔌 Connecting to VPN..."
  
	npx playwright test > /dev/null 2>&1
}

connect_vpn() {
	echo "$SUDO_PASSWORD" | sudo -S openvpn --config client.ovpn --auth-user-pass "$AUTH_FILE" --daemon --log /var/log/open-vpn-connection.log
}

cleanup_auth() {
  echo ""
  echo "🧹 Cleaning up stale auth files..."
  
	rm -f "$AUTH_FILE" "$AUTH_STATE"
}

# --- Main Flow ---

# Step 1: Run Playwright to fetch credentials
if ! retrieve_vpn_credentials; then
  echo ""
  echo "❌ VPN connected failed. Aborting."

  exit 1
fi

# Step 2: Try VPN connection
if connect_vpn; then
  echo ""
  echo "✅ VPN connected successfully!"

  exit 0
fi

# Step 3: Connection failed — likely expired token
echo ""
echo "⚠️ VPN connection failed. Credentials may be expired."
echo "🔄 Re-fetching credentials..."

cleanup_auth

if ! retrieve_vpn_credentials; then
  echo ""
  echo "❌ VPN connected failed on retry. Aborting."

  exit 1
fi

# Step 4: Retry VPN connection
if connect_vpn; then
  echo ""
  echo "✅ VPN connected successfully with new credentials!"

  exit 0
fi

echo "❌ VPN connection failed after retry. Check your config or network."
exit 1