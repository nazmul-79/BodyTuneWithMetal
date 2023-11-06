import { Server, Socket } from 'socket.io';
import amqp from 'amqplib/callback_api.js';


export function socketConnectionHandler(ioServer, socket) {
    socket.on('joinRoomEvent', (roomId) => {
        socket.join(roomId);
        console.log('user entered in room: ' + roomId);
        try {
            amqp.connect(process.env.RMQ_CONNECTION, (err, conn) => {
                if (err) {
                    throw err;
                }
                conn.createChannel((err, ch) => {
                    if (err) {
                        throw err;
                    }
                    ch.assertQueue(roomId, { durable: false });
                    console.log('room id ', roomId)
                    ch.consume(roomId, (msg) => {
                        const m = msg.content.toString();
                        console.log('Room msg received from RMQ', m);
                        ioServer.sockets.to(roomId).emit('stateUpdateEvent', m);
                        ch.ack(msg);
                        socket.disconnect();
                    });
                });
            });
        } catch (err) {
            console.log(err)
            socket.to(roomId).emit('errorOccured', err);
            socket.disconnect();
        }
    });
}