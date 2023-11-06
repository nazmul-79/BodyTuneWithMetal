import app from './app.js';
import { socketConnectionHandler } from './socket.js'
import http from 'http';
// import mongoose from 'mongoose';
import { Server, Socket } from 'socket.io';

// mongoose.connect(process.env.MONGO_DB_CONNECTION!, {
//     useNewUrlParser: true,
//     useUnifiedTopology: true,
//     dbName: process.env.MONGO_DB_DATABASE
// },
//     () => {
//         console.log('connected to database');
//     }
// );

const HOST = process.env.HOST || 'localhost'
const PORT = process.env.PORT || 3000;
const ORIGIN = process.env.ALLOWED_HOST || '*';

const server = http.createServer(app);
const io = new Server(server, {
    cors: {
        origin: ORIGIN,
        credentials: true
    },
});

server.listen(PORT, '172.24.2.5');
// server.listen(PORT);

io.on('connection', (socket) => {
    console.log('client connected: ' + socket.id);
    socketConnectionHandler(io, socket);
});

io.on('disconnect', (reason) => {
    console.log('user disconnected', reason);
});

server.on('error', (err) => {
    console.log(err);
});

server.on('listening', () => {
    console.log('Listening on ' + PORT);
});
