// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "GGWebViewJavascriptBridge",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "GGWebViewJavascriptBridge",
            targets: ["GGWebViewJavascriptBridge"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "GGWebViewJavascriptBridge",
            path: "GGWebViewJavascriptBridge/Classes",
            publicHeadersPath: "."
        )
    ]
)
