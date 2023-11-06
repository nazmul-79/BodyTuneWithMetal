import { io } from "/socket.io.esm.min.js";
const socket = io("ws://172.24.2.5:3000", { reconnectionDelayMax: 10000 });
socket.on('connect', () => {
    logTimeLine('connected to server')
    console.log('connected to server')
});

socket.on('stateUpdateEvent', (msg) => {
    logTimeLine(`update received ${msg}`)
    console.log(msg)
})

document.getElementById("submitButton").addEventListener("click", submitRequest);

function submitRequest() {
    let platform = document.getElementById("platform").value;
    let link = document.getElementById("link").value;
    logTimeLine(`request submitting ${platform} ${link}`)
    fetch("http://172.24.2.5:3000/api/v1/download", {
        method: "POST",
        body: JSON.stringify({
            url: link,
            platform: platform
        }),
        headers: {
            "Content-type": "application/json; charset=UTF-8"
        }
    })
        .then((response) => response.json())
        .then((json) => {
            logTimeLine(`response received ${JSON.stringify(json)}`)
            const roomID = json.submissionRoom
            socket.emit('joinRoomEvent', roomID)
        });
}

function logTimeLine(msg) {
    const node = document.createElement("li");
    const preNode = document.createElement('pre')
    const codeNode = document.createElement('code')
    const textNode = document.createTextNode(msg)
    codeNode.append(textNode)
    preNode.append(codeNode)
    node.appendChild(preNode);
    document.getElementById("timeline-list").appendChild(node);
}