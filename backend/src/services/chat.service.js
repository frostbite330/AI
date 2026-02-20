const firestore = require('../config/firebase');
const { chatCompletion } = require('./openai.service');

async function processChat({ userId, message }) {
  const docRef = firestore.collection('users').doc(userId).collection('chats').doc('default');
  const snapshot = await docRef.get();
  const history = snapshot.exists ? snapshot.data().messages : [];

  const payload = [...history, { role: 'user', content: message }];
  const assistantResponse = await chatCompletion(payload);

  const updated = [
    ...payload,
    { role: 'assistant', content: assistantResponse },
  ].map((item, index) => ({
    id: `${Date.now()}-${index}`,
    ...item,
    createdAt: new Date().toISOString(),
  }));

  await docRef.set({ messages: updated, updatedAt: new Date().toISOString() });
  return updated;
}

module.exports = { processChat };
