import { test } from "@playwright/test";
import path from "path";
import fs from "fs";

test("Copy vpn password", async ({ page }) => {
  await page.goto(process.env.VPN_CLIENT_URL);

  await page
    .getByRole("button", {
      name: /copy/i,
    })
    .click();
  const code = await page.evaluate(() => navigator.clipboard.readText());

  const output = path.join(__dirname, "../vpn-auth.txt");

  fs.writeFileSync(output, `${process.env.GOOGLE_EMAIL}\n${code}\n`);
});
