// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "resend-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Resend", targets: ["Resend"]),
        .library(name: "Resend HTTP Client", targets: ["Resend HTTP Client"]),
        .library(name: "Resend Sender", targets: ["Resend Sender"]),
        .library(name: "Resend Test Support", targets: ["Resend Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Resend HTTP Client: the origin and the bearer token over http-client"),
        .trait(name: "Mail", description: "Resend Sender: a Mail.Sender of mail over the interface", enabledTraits: ["HTTPClient"]),
        .trait(name: "Generator", description: "Resend Generator: writes Sources/Resend/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros", "IETF_RFC_9562"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["Form", "JSON"]),
        .package(url: "https://github.com/rule-codes/mail", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_4648", "IETF_RFC_3339", "IETF_RFC_9562"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Resend Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Resend",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Email", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .target(name: "Resend Types"),
            ]
        ),
        .target(
            name: "Resend HTTP Client",
            dependencies: [
                .target(name: "Resend"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Resend Sender",
            dependencies: [
                .target(name: "Resend"),
                .target(name: "Resend HTTP Client"),
                .product(name: "Mail", package: "mail", condition: .when(traits: ["Mail"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Mail"])),
                .product(name: "Email", package: "email", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["Mail"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Mail"])),
            ]
        ),
        .target(
            name: "Resend Test Support",
            dependencies: [
                .target(name: "Resend"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP", package: "http"),
                .product(name: "Byte Test Support", package: "byte"),
                .product(name: "JSON", package: "json"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "Resend Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Resend Tests",
            dependencies: [
                .target(name: "Resend"),
                .target(name: "Resend HTTP Client"),
                .target(name: "Resend Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .testTarget(
            name: "Resend Test Support Tests",
            dependencies: [
                .target(name: "Resend"),
                .target(name: "Resend Test Support"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .testTarget(
            name: "Resend Sender Tests",
            dependencies: [
                .target(name: "Resend Sender"),
                .product(name: "Mail", package: "mail", condition: .when(traits: ["Mail"])),
                .product(name: "Email", package: "email", condition: .when(traits: ["Mail"])),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
