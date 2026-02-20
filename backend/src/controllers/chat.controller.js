const { processChat } = require('../services/chat.service');

async function chat(req, res, next) {
  try {
    const { userId, message } = req.body;
    if (!userId || !message) {
      return res.status(400).json({ error: 'userId and message are required' });
    }

    const messages = await processChat({ userId, message });
    return res.json({ messages });
  } catch (error) {
    return next(error);
  }
}

module.exports = { chat };
