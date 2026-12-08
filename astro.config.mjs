import { defineConfig } from "astro/config";
import vercel from "@astrojs/vercel";
import sitemap from "@astrojs/sitemap";
import tailwindcss from "@tailwindcss/vite";

// https://astro.build/config
export default defineConfig({
    site: "https://www.jaycem.dev",
    adapter: vercel(),
    i18n: {
        locales: ["es", "en"],
        defaultLocale: "en",
    },
    integrations: [sitemap()],
    vite: {
        plugins: [tailwindcss()],
    },
});
