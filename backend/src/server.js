const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');

const { port } = require('./config/env');
const rateLimiter = require('./middleware/rateLimiter');
const errorHandler = require('./middleware/errorHandler');
const chatRoutes = require('./routes/chat.routes');

const app = express();

app.use(helmet());
app.use(cors());
app.use(express.json({ limit: '5mb' }));
app.use(morgan('combined'));
app.use('/api', rateLimiter);
app.use('/api', chatRoutes);
app.get('/health', (_, res) => res.json({ status: 'ok' }));
app.use(errorHandler);

app.listen(port, () => {
  console.log(`Backend running on port ${port}`);
});
