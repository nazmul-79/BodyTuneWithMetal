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
      "haiku:Rectangle-3-92f4a4d30e45da7d": {
        "sizeMode.y": 1,
        fill: "none",
        "style.margin": "0",
        "style.padding": "0",
        "style.border": "0",
        "sizeAbsolute.x": 121,
        "sizeMode.x": 1,
        "sizeAbsolute.y": 166,
        "style.position": "absolute",
        "translation.x": 283.38203611333967,
        "translation.y": 186.2279967994571,
        "style.zIndex": { "0": { value: 1, edited: true } },
        "scale.x": 1.2,
        "scale.y": 1,
        opacity: 1,
        "rotation.y": 0
      },
      "haiku:Rect-5aaedf7daf3eba7f": {
        width: 121,
        height: 166,
        fill: "#FFB800"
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
          "haiku-id": "Rectangle-3-92f4a4d30e45da7d",
          "haiku-title": "Rectangle 3",
          "haiku-source": "designs/Rectangle 3.svg"
        },
        children: [
          {
            elementName: "rect",
            attributes: { "haiku-id": "Rect-5aaedf7daf3eba7f" },
            children: []
          }
        ]
      }
    ]
  }
};
