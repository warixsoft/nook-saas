import type { Config } from "tailwindcss";
const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: { nook: { zinc: "#F4F4F5", ink: "#18181B", indigo: "#3D4FE0", line: "#E4E4E7" } },
      fontFamily: { sans: ["var(--font-sans)"] },
    },
  },
  plugins: [],
};
export default config;
