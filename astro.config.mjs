import { defineConfig, fontProviders } from "astro/config";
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
    fonts: [
        {
            provider: fontProviders.fontsource(),
            name: "Inter",
            cssVariable: "--font-inter",
            weights: ["100 900"],
            styles: ["normal"],
            subsets: ["latin", "latin-ext"],
        },
        {
            provider: fontProviders.fontsource(),
            name: "JetBrains Mono",
            cssVariable: "--font-jetbrains-mono",
            weights: ["100 800"],
            styles: ["normal"],
            subsets: ["latin", "latin-ext"],
            fallbacks: ["monospace"],
        },
    ],
    integrations: [sitemap()],
    vite: {
        plugins: [tailwindcss()],
    },
});
