import express, { Express, Request, Response } from 'express';
import dotenv from 'dotenv';
import path from 'path';
import { fileURLToPath } from 'url';

dotenv.config();

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const app: Express = express();
const port = (process.env.PORT ? parseInt(process.env.PORT, 10) : 3000);

// Middleware
app.use(express.json());
app.use(express.static('dist'));

// API Routes
app.get('/api/health', (req: Request, res: Response) => {
  res.json({ status: 'ok', timestamp: new Date().toISOString() });
});

app.get('/api/config', (req: Request, res: Response) => {
  res.json({
    apiUrl: process.env.APP_URL || `http://localhost:${port}`,
    hasGeminiKey: !!process.env.GEMINI_API_KEY,
  });
});

// Serve React app
app.get('*', (req: Request, res: Response) => {
  res.sendFile(path.join(__dirname, 'dist', 'index.html'));
});

// Error handling
app.use((err: any, req: Request, res: Response, next: any) => {
  console.error(err);
  res.status(500).json({ error: 'Internal Server Error' });
});

app.listen(port, '0.0.0.0', () => {
  console.log(`Server running at http://localhost:${port}`);
  console.log(`Health check: http://localhost:${port}/api/health`);
});

export default app;
