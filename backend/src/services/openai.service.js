const OpenAI = require('openai');
const { openAiApiKey } = require('../config/env');

const client = new OpenAI({ apiKey: openAiApiKey });

async function chatCompletion(messages) {
  const completion = await client.chat.completions.create({
    model: 'gpt-4o-mini',
    messages,
    temperature: 0.4,
  });

  return completion.choices[0]?.message?.content ?? 'No response available.';
}

module.exports = { chatCompletion };
