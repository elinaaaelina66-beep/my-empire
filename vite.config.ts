import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import { vitePwa } from 'vite-plugin-pwa'

export default defineConfig({
  plugins: [react(), vitePwa({ register: true, includeAssets: ['favicon.ico', 'apple-touch-icon.png'] })],
})