import { Router } from 'express';
import { connect } from 'amqplib/callback_api.js';
import { getRandomName } from '../utils/utils.js';

const router = Router()

router.get('/test', (req, res) => {
    res.status(200).json({
        'status': 'OK',
        'msg': 'test request received'
    });
});

router.post('/download', (req, res) => {
    const host = process.env.RMQ_CONNECTION || 'amqp://localhost';
    connect(host, (err, conn) => {
        if (err) {
            res.status(500).json(err);
            return
        }
        conn.createChannel((chErr, channel) => {
            if (chErr) {
                res.status(500).json(err);
                return
            }
            const queueName = process.env.RMQ_SUBMISSION_CHANNEL || 'submission_queue';
            const roomName = getRandomName(10);
            const msg = {
                submissionRoom: roomName,
                submission: req.body
            }
            channel.assertQueue(queueName, { durable: false });
            channel.sendToQueue(queueName, Buffer.from(JSON.stringify(msg)));
            setTimeout(() => {
                conn.close();
                console.log('Submission sent to queue', msg);
            }, 500);
            res.status(200).json({
                submissionRoom: roomName,
                message: 'Submission queued'
            });
        });
    });
});

export default router;