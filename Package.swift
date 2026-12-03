// swift-tools-version: 5.10
import PackageDescription

// a library that exports nothing can not be a dll, so windows links it into whatever uses it
#if os(Windows)
  let libraryType: Product.Library.LibraryType? = nil
#else
  let libraryType: Product.Library.LibraryType? = .dynamic
#endif

let package = Package(
  name: "MetaOpenTimelineIO",
  platforms: [
    .macOS(.v14),
    .visionOS(.v1),
    .iOS(.v17),
    .tvOS(.v17),
    .watchOS(.v10),
  ],
  products: [
    .library(
      name: "any",
      type: libraryType,
      targets: ["any"]
    ),
    .library(
      name: "OpenTimelineIO",
      type: libraryType,
      targets: ["any", "nonstd", "rapidjson", "OpenTime", "OpenTimelineIO"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/wabiverse/MetaImath.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaMicrosoftSTL.git", from: "1.0.1"),
  ],
  targets: [
    .target(
      name: "any",
      publicHeadersPath: "include",
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
      ]
    ),
    .target(
      name: "nonstd",
      publicHeadersPath: "include",
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
      ]
    ),
    .target(
      name: "rapidjson",
      publicHeadersPath: "include",
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
      ]
    ),
    .target(
      name: "OpenTime",
      dependencies: [
        .target(name: "any"),
        .target(name: "nonstd"),
        .target(name: "rapidjson"),
        .product(name: "Imath", package: "MetaImath"),
        .product(name: "MicrosoftSTL", package: "MetaMicrosoftSTL", condition: .when(platforms: [.windows])),
      ],
      path: "Sources/OpenTimelineIO/src/opentime",
      publicHeadersPath: "include",
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
      ]
    ),
    .target(
      name: "OpenTimelineIO",
      dependencies: [
        .target(name: "OpenTime"),
      ],
      path: "Sources/OpenTimelineIO/src/opentimelineio",
      exclude: [
        "CORE_VERSION_MAP.last.cpp",
      ],
      publicHeadersPath: "include",
      cxxSettings: [
        .headerSearchPath("include/opentimelineio"),
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
      ]
    ),
  ],
  cLanguageStandard: .gnu17,
  cxxLanguageStandard: .cxx17
)
