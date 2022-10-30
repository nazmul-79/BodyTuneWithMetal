var Haiku = require("@haiku/core");
module.exports = {
  metadata: {
    uuid: "HAIKU_SHARE_UUID",
    version: "0.0.0",
    organization: "Haiku",
    project: "Desktop",
    branch: "master",
    folder: "/Users/bcldevice8/Desktop",
    username: "user@haiku.ai",
    root: "HAIKU_CDN_PROJECT_ROOT",
    core: "5.1.2",
    title: "Main",
    type: "haiku",
    relpath: "code/main/code.js"
  },
  options: {},
  states: {},
  eventHandlers: {},
  timelines: {
    Default: {
      "haiku:Main-03757d2ca1026e0a": {
        "style.WebkitTapHighlightColor": "rgba(0,0,0,0)",
        "style.position": "relative",
        "style.overflowX": "hidden",
        "style.overflowY": "hidden",
        "sizeAbsolute.x": 550,
        "sizeAbsolute.y": 400,
        "sizeMode.x": 1,
        "sizeMode.y": 1,
        "sizeMode.z": 1
      },
      "haiku:Exclude-16317c61e26bcba0": {
        "sizeAbsolute.y": 318,
        fill: "none",
        "style.margin": "0",
        "style.padding": "0",
        "style.border": "0",
        "sizeAbsolute.x": 249,
        "sizeMode.x": 1,
        "style.position": "absolute",
        "sizeMode.y": 1,
        "translation.x": 275,
        "translation.y": 200,
        "style.zIndex": 1,
        opacity: 1,
        "rotation.x": {
          "0": { value: 0, edited: true, curve: "easeInOutQuad" },
          "983": { value: 1.46, edited: true }
        }
      },
      "haiku:Path-cd595d4fb9f92512": {
        fillRule: "evenodd",
        clipRule: "evenodd",
        d: "M249 0H0V318H249V0ZM242 9.49254H7V308.507H242V9.49254Z",
        fill: "#FF8A01",
        strokeDasharray: { "0": { value: "", edited: true } },
        strokeDashoffset: { "0": { value: "", edited: true } }
      }
    }
  },
  template: {
    elementName: "div",
    attributes: { "haiku-id": "Main-03757d2ca1026e0a", "haiku-title": "Main" },
    children: [
      {
        elementName: "svg",
        attributes: {
          version: "1.1",
          xmlns: "http://www.w3.org/2000/svg",
          "xmlns:xlink": "http://www.w3.org/1999/xlink",
          "haiku-id": "Exclude-16317c61e26bcba0",
          "haiku-title": "Exclude",
          "haiku-source": "designs/Exclude.svg#lock"
        },
        children: [
          {
            elementName: "path",
            attributes: { "haiku-id": "Path-cd595d4fb9f92512" },
            children: []
          }
        ]
      }
    ]
  }
};
