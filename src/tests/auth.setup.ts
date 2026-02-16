import { expect, test as setup } from "@playwright/test";
import path from "path";
import fs from "fs";
import { generate } from "otplib";

const authFile = path.join(__dirname, "../../playwright/.auth/user.json");

setup("authenticate", async ({ page }) => {
  if (fs.existsSync(authFile)) {
    setup.skip();
  }

  await page.goto(process.env.VPN_CLIENT_URL);

  const link = page.locator("a", {
    hasText: /sign in/i,
  });

  await link.click();

  await page.getByLabel(/email or phone/i).fill(process.env.GOOGLE_EMAIL);
  await page
    .getByRole("button", {
      name: /next/i,
    })
    .click();

  await page
    .getByLabel(/enter your password/i)
    .fill(process.env.GOOGLE_PASSWORD);
  await page
    .getByRole("button", {
      name: /next/i,
    })
    .click();

  await page.getByText(/Google Authenticator/i).click();

  const token = await generate({
    secret: process.env.GOOGLE_TOTP_SECRET,
  });
  await page.getByLabel(/enter code/i).fill(token);
  await page
    .getByRole("button", {
      name: /next/i,
    })
    .click();

  await expect(page.getByRole("button", { name: /copy/i })).toBeVisible();

  await page.context().storageState({
    path: authFile,
  });
});
