// next.config.js or vite deployment config
export default {
  // For Vercel deployment
  buildCommand: "npm run build",
  outputDirectory: "dist",
  
  // Environment variables to expose to frontend
  env: {
    PUBLIC_API_URL: process.env.APP_URL || "http://localhost:3000"
  }
};
