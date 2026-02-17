# 🔐 VPN Connection

Automate your OpenVPN connection workflow with one command. This tool uses [Playwright](https://playwright.dev/) to log in to your VPN portal via Google SSO (with TOTP-based 2FA), extract the connection credentials, and feed them directly into OpenVPN — no manual copy-pasting required.

## ✨ Features

- **Automated Google SSO Login** — Signs into the VPN portal using Google email, password, and TOTP secret
- **Credential Extraction** — Copies the VPN auth token from the portal via Playwright browser automation
- **OpenVPN Integration** — Connects to the VPN using the extracted credentials with a single command
- **Auto Retry** — Automatically re-fetches credentials and retries if the initial connection fails
- **Simple CLI** — `make connect`, `make disconnect`, `make toggle`, `make status`

## 📋 Prerequisites

- **OpenVPN** — `brew install openvpn`
- **Bun** — `curl -fsSL https://bun.sh/install | bash`
- An `.ovpn` configuration file (`client.ovpn`)
- A Google account with TOTP-based 2FA (Google Authenticator)

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/your-username/vpn-connection.git
cd vpn-connection
```

### 2. Install dependencies

```bash
bun install
```

### 3. Configure environment variables

Create a `.env` file in the project root:

```env
VPN_CLIENT_URL=https://your-vpn-portal.example.com

GOOGLE_EMAIL=your-email@example.com
GOOGLE_PASSWORD=your-google-password
GOOGLE_TOTP_SECRET=YOUR_TOTP_SECRET_KEY
```

| Variable             | Description                                 |
| -------------------- | ------------------------------------------- |
| `VPN_CLIENT_URL`     | URL of the VPN client web portal            |
| `GOOGLE_EMAIL`       | Google account email for SSO login          |
| `GOOGLE_PASSWORD`    | Google account password                     |
| `GOOGLE_TOTP_SECRET` | Base32 TOTP secret for Google Authenticator |

### 4. Add your OpenVPN config

Place your OpenVPN configuration file as `client.ovpn` in the project root.

## 📖 Usage

```bash
# Connect to VPN
make connect

# Disconnect from VPN
make disconnect

# Toggle connection on/off
make toggle

# Check VPN status
make status

# Show all available commands
make help
```

## 📄 License

[ISC](https://opensource.org/licenses/ISC) © [Panupong Tipjoi](https://panupong.io)
