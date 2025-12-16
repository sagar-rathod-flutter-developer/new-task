const express = require('express');
const http = require('http');
const { Server } = require('socket.io');
const cors = require('cors');

const app = express();
app.use(cors());
const server = http.createServer(app);

const io = new Server(server, {
  cors: {
    origin: '*',
    methods: ['GET', 'POST'],
  },
});

// Map to store messages per task
const taskMessages = {};

io.on('connection', (socket) => {
  console.log('New client connected:', socket.id);

  // Join a task room
  socket.on('join_task', (taskId) => {
    socket.join(taskId);
    console.log(`${socket.id} joined task ${taskId}`);

    // Send existing messages
    if (taskMessages[taskId]) {
      socket.emit('previous_messages', taskMessages[taskId]);
    }
  });

  // Listen for new messages
  socket.on('send_message', (data) => {
    const { taskId, senderId, senderName, content } = data;

    const message = { senderId, senderName, content, timestamp: new Date() };
    
    // Save message
    if (!taskMessages[taskId]) taskMessages[taskId] = [];
    taskMessages[taskId].unshift(message); // newest first

    // Broadcast to all users in the task room
    io.to(taskId).emit('receive_message', message);
  });

  socket.on('disconnect', () => {
    console.log('Client disconnected:', socket.id);
  });
});

server.listen(3000, () => console.log('Socket.IO server running on port 3000'));
