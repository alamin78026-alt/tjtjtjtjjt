<div align="center">
<img width="1200" height="475" alt="GHBanner" src="https://github.com/user-attachments/assets/0aa67016-6eaf-458a-adb2-6e31a0763ed6" />
</div>

# Run and deploy your AI Studio app

This contains everything you need to run your app locally.

View your app in AI Studio: https://ai.studio/apps/b6b2235f-6989-4744-91e1-b703cec6d291

## Run Locally

**Prerequisites:** Node.js (v18+)

1. Install dependencies:
   ```bash
   npm install
   ```

2. Create `.env` file with your configuration:
   ```env
   GEMINI_API_KEY=your_gemini_api_key_here
   APP_URL=http://localhost:3000
   PORT=3000
   NODE_ENV=development
   ```

3. Run the development server:
   ```bash
   npm run dev
   ```
   App will be available at: http://localhost:3000

4. Or run the production server:
   ```bash
   npm run build
   npm run start
   ```

## Build for Production

```bash
npm run build:all
npm run start
```

Server will run on port 3000 and serve the built React app.

## Deploy to Cloud

### Option 1: Vercel (Recommended)

```bash
npm install -g vercel
vercel login
vercel
```

Then configure environment variables in Vercel dashboard:
- `GEMINI_API_KEY`
- `APP_URL` (your Vercel domain)

How to add the `GEMINI_API_KEY` secret (if missing):

- Via Vercel Dashboard: Project → Settings → Environment Variables → Add `GEMINI_API_KEY`.
- Or with Vercel CLI:

```bash
# Add secret value to Vercel (recommended to keep value private)
vercel secrets add GEMINI_API_KEY "your_gemini_api_key_here"

# Then add the environment variable for your project (production, preview, development)
vercel env add GEMINI_API_KEY production
```

If the secret is not created and referenced directly in the project config, deployment can fail. Create the secret before deploying.

### Option 2: Railway.app

1. Push to GitHub
2. Connect GitHub repo to Railway.app
3. Add environment variables:
   - `GEMINI_API_KEY`
   - `APP_URL` (Railway domain)
   - `NODE_ENV=production`

### Option 3: Heroku

```bash
heroku create your-app-name
heroku config:set GEMINI_API_KEY=your_key
git push heroku main
```

### Option 4: Docker

```bash
docker build -t vividflow .
docker run -e GEMINI_API_KEY=your_key -p 3000:3000 vividflow
```

## API Endpoints

- `GET /api/health` - Server health check
- `GET /api/config` - Get app configuration

## Available Scripts

- `npm run dev` - Development server with Vite
- `npm run build` - Build React frontend
- `npm run start` - Start production server
- `npm run lint` - TypeScript check
- `npm run build:all` - Build + TypeScript check
- `npm run clean` - Remove dist folder

## Tech Stack

- React 19
- TypeScript
- Vite
- Tailwind CSS
- Express.js
- Google Gemini AI
- Motion (Animations)
- Lucide React (Icons)
