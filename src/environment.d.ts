declare namespace NodeJS {
  interface ProcessEnv {
    VPN_CLIENT_URL: string;

    GOOGLE_EMAIL: string;
    GOOGLE_PASSWORD: string;
    GOOGLE_TOTP_SECRET: string;
  }
}
