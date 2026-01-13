import {defineConfig} from "eslint/config";
import prettierPlugin from "eslint-plugin-prettier/recommended";

export default defineConfig(
  prettierPlugin,
  {
    ignores: [".yarn/**/*", ".pnp.*"]
  },
  {
    name: "repro/prettier",
    rules: {
      "prettier/prettier": "error"
    }
  }
);
