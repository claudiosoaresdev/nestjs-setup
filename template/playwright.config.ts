import { defineConfig } from '@playwright/test';

const port = process.env.PORT ?? '3000';

export default defineConfig({
  testDir: './playwright',
  testMatch: '**/*.pw.ts',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  reporter: [['html', { open: 'never' }]],
  use: { baseURL: `http://localhost:${port}` },
  webServer: {
    command: 'npm run build && npm run start:prod',
    url: `http://localhost:${port}`,
    reuseExistingServer: !process.env.CI,
    timeout: 120_000,
  },
});
