// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterRustMacro",
    products: [
        .library(name: "TreeSitterRustMacro", targets: ["TreeSitterRustMacro"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterRustMacro",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterRustMacroTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterRustMacro",
            ],
            path: "bindings/swift/TreeSitterRustMacroTests"
        )
    ],
    cLanguageStandard: .c11
)
