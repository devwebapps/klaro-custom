import { defineConfig } from 'vite';
import { resolve } from 'path';

export default defineConfig({
    build: {
        outDir: 'public',
        emptyOutDir: true,
        rollupOptions: {
            input: resolve(__dirname, 'src/index.js'),
            output: {
                entryFileNames: 'klaro.js',
                format: 'iife',
                dir: 'public',
            },
        },
    },
});