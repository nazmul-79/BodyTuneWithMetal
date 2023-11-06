import express from 'express';
import dotenv from 'dotenv';
import cors from 'cors';
import helmet from 'helmet';
import morgan from 'morgan';
import path from 'path';
// routes
import TestRoutes from './routes/test.js';
import ApiRoutes from './routes/api.js'

dotenv.config();
const __dirname = path.resolve();

const app = express();

app.use(morgan('combined'));
app.use(cors({ origin: process.env.ALLOWED_HOST }))
// app.use(helmet());
app.use(express.json({ limit: '256kb' }));
app.use(express.urlencoded({ limit: '256kb', extended: true }));
app.set('view engine', 'ejs')
app.use(express.static(path.join(__dirname, 'public')));

// use routes
app.use('/api/v1/', ApiRoutes);
app.use('/', TestRoutes);

export default app;