// Copy to the repo root (next to package.json). For plain browser JS loaded with <script> tags,
// e.g. robot_web_ui. Next.js / Vite repos: keep the ESLint config the framework generated instead.
// npm i -D eslint @eslint/js globals prettier
import js from '@eslint/js';
import globals from 'globals';

export default [
  { ignores: ['**/vendor/**', '**/*.min.js'] }, // third-party code
  js.configs.recommended,
  {
    files: ['**/*.js'], // .mjs files (this config) stay ES modules
    languageOptions: {
      sourceType: 'script', // classic <script> tags; use 'module' if the code uses import/export
      globals: {
        ...globals.browser,
        ROSLIB: 'readonly', // roslibjs
        // Add functions that one file defines and another file calls, e.g.
        // connect: 'readonly',
      },
    },
    rules: {
      // Top-level names may be used by another <script> file; unused locals are still reported.
      'no-unused-vars': ['error', { vars: 'local' }],
      // The file that defines a name listed in globals above is not a redeclaration.
      'no-redeclare': ['error', { builtinGlobals: false }],
    },
  },
];
