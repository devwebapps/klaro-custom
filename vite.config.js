import { defineConfig } from 'vite';
import { resolve } from 'path';

export default defineConfig({
    publicDir: false,
    build: {
        outDir: 'dist',
        emptyOutDir: true,
        rollupOptions: {
            input: resolve(__dirname, 'src/index.js'),
            output: {
                entryFileNames: 'klaro-custom.js',
                format: 'iife',
                dir: 'dist',
            },
        },
    },
});