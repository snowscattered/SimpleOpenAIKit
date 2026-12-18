# SimpleOpenAIKit

English | [中文](README.zh-CN.md)

## Table of Contents

- [Introduction](#introduction)
- [Installation](#installation)
- [Requirements](#requirements)
- [OpenAI](#openai)
  - [Supported Resources](#openai-supported-resources)
  - [Define a Client](#openai-define-a-client)
  - [Usage](#usage)
    - [Vision](#vision)
    - [Tool](#tool)
    - [Request Option](#request-option)
  - [Async Response](#async-response)
  - [Decision](#decision)
  - [Stream](#stream)
  - [Chat](#chat)
  - [Embedding](#embedding)
  - [Audio](#audio)
  - [Models](#models)
  - [Completions](#completions)
  - [Images](#images)
  - [Files](#files)
  - [Uploads](#uploads)
  - [Videos](#videos)
  - [Realtime](#realtime)
  - [Beta Realtime](#beta-realtime)
- [Anthropic](#anthropic)
  - [Supported Resources](#anthropic-supported-resources)
  - [Anthropic Files](#anthropic-files)
  - [Message](#message)
- [TypeSafe](#typesafe)
  - [Supported Resources](#typesafe-supported-resources)
  - [System One](#system-one)
    - [System One Images](#system-one-images)
- [License](#license)

## Introduction

SimpleOpenAIkit is a lightweight client built specifically for Swift developers, designed to fill the gap left by the absence of an official OpenAI Swift SDK. It provides a seamless, efficient, and Swift‑native way to interact with OpenAI’s REST APIs. This project is primarily inspired by [OpenAIKit](https://github.com/OpenDive/OpenAIKit), [openai-python](https://github.com/openai/openai-python), [anthropic-sdk-python](https://github.com/anthropics/anthropic-sdk-python) and [typesafe-sdk-python](https://github.com/typesafe-ai/typesafe-sdk-python), enabling developers to quickly migrate and integrate their existing `openai-python` code into Swift applications with minimal friction. In addition, it also includes built‑in support for the Anthropic API, making it easy to switch between different model providers as needed.

## Installation

The [Swift Package Manager](https://swift.org/package-manager/) allows developers to easily integrate packages into Xcode projects and packages, and is fully integrated into the Swift compiler.

#### SPM Through Xcode Project

1. File > Swift Packages > Add Package Dependency
2. Add `https://github.com/snowscattered/SimpleOpenAIKit.git`
3. Select "Up to next Major" with "1.0.0"

#### SPM Through Xcode Package

Once you have your Swift package set up, add the Git link within the dependencies value of your `Package.swift` file.

```swift
dependencies: [
    .package(url: "https://github.com/snowscattered/SimpleOpenAIKit.git", .upToNextMajor(from: "1.0.0"))
]
```

## Requirements

| Platform | Minimum Swift Version | Installation | Status |
| --- | --- | --- | --- |
| iOS 13.0+ / macOS 12.0+ / tvOS 13.0+ / watchOS 6.0+ / Mac Catalyst 13.0+ | 6.3 | [Swift Package Manager](#installation) | Fully Tested |

## OpenAI

### OpenAI Supported Resources

The following list is based on the top-level properties in `Sources/SimpleOpenAIKit/Clinet/OpenAI/OpenAI.swift`; `✅` means enabled, `❌` means still commented out and not yet supported. `AsyncOpenAI.swift` exposes the same namespace list in its Async variants.

| Namespace | OpenAI.swift Status | Primary Methods |
| --- | --- | --- |
| `models` | ✅ | `list`, `retrieve`, `delete` |
| `completions` | ✅ | `create`, `stream` |
| `chat.completions` | ✅ | `create`, `stream`, `parse` |
| `embeddings` | ✅ | `create` |
| `decisions` | ✅ | `create` |
| `images` | ✅ | `generate`, `edit`, `generateStream`, `editStream` |
| `audio` | ✅ | `speech.create`, `speech.stream`, `transcriptions.create`, `transcriptions.stream` |
| `responses` | ✅ | `create`, `stream`, `parse` |
| `files` | ✅ | `create`, `list`, `retrieve`, `delete` |
| `uploads` | ✅ | `create`, `cancel`, `complete`, `upload_file_chunked`, `part.create` |
| `videos` | ✅ | `create`, `list`, `retrieve`, `delete`, `edit`, `create_character`, `create_and_poll` |
| `realtime` | ✅ | `connect`, `send`, `recv`, plus session / response / item event methods |
| `beta.realtime` | ✅ |now olny supprot `Realtime`  |
| `vector_stores` | ❌ | - |
| `batches` | ❌ | - |
| `fine_tuning` | ❌ | - |
| `containers` | ❌ | - |
| `skills` | ❌ | - |
| `moderations` | ❌ | - |
| `webhooks` | ❌ | - |
| `conversations` | ❌ | - |
| `evals` | ❌ | - |

### OpenAI Define a Client

```swift
import Foundation
import SimpleOpenAIKit

let openAISyncClient = OpenAI(api_key: "YOUR_API_KEY")
let openAIAsyncClient = AsyncOpenAI(api_key: "YOUR_API_KEY")
```

To point at a custom gateway, pass `base_url`:

```swift
let openAIAsyncClient = AsyncOpenAI(
    api_key: "YOUR_API_KEY",
    base_url: URL(string: "https://your-gateway.example.com/v1")
)
```

### Usage

> **Warning**: The OpenAI sync client is experimental and intended for testing or quick verification. Prefer `AsyncOpenAI` in production.

```swift
func openAISyncResponse() throws {
    let response = try openAISyncClient.responses.create(
        parameters: .init(
            model: "your-model",
            input: "who are you?"
        )
    )
    print(response.output_text)
}

func openAISyncResponseStream() throws {
    let stream = try openAISyncClient.responses.stream(
        parameters: .init(
            model: "your-model",
            input: "Tell me a short story."
        )
    )

    try stream.forEach { chunk in
        print(chunk)
    }
}
```

#### Vision

```swift
func openAIVisionExample() throws {
    let params: ResponseParameters = .init(
        model: "your-model",
        input: [
            .user(.array([
                .input_text(""),
                .input_image(.init(image_url: ""))
            ]))
        ],
    )

    let response = try openAISyncClient.responses.create(
        parameters: params
    )
    print(response.output_text)
}
```

#### Tool

Chat, Message, and Response use the same tool definition and `.init(Tool.self)` format. Only the parameter type and its `tools` property differ.

> **Note**: The same tool can also be used with Foundation Models' `Tool`. This package does not generate that compatibility automatically, so you need to add the Foundation Models `Tool` conformance and annotate the argument types with `@Generable` yourself.

```swift
struct WeatherTool: ToolProtocol {
    static let name: String = "fetch_weather"
    static let description: String = "Fetch the weather for a given location."
    static let strict: Bool? = true

    @ReferArgument
    struct Location {
        let lat: Float
        let long: Float
    }

    @MainArgument
    struct Argument {
        @ArgumentDescription("The location to fetch the weather for.")
        @ReferToolArgument
        let location: Location
        let time: Double
    }

    static func call(arguments: Argument) async throws -> String {
        "sunny"
    }
}

func openAIToolExample() async throws {
    var parameters: ResponseCreateParameters = .init(
        model: "your-model",
        input: "Could you fetch the current weather for lat=40.7128, lon=-74.0060? Also tell me what it'll be like in 5 hours?"
    )
    parameters.tools = [.init(WeatherTool.self)]

    let response = try await openAIAsyncClient.responses.create(
        parameters: parameters
    )

    for item in response.output {
        switch item {
        case .function_call(let functionCall):
            let arguments = try JSONDecoder().decode(
                WeatherTool.Argument.self,
                from: Data(functionCall.arguments.utf8)
            )
            print(try await WeatherTool.call(arguments: arguments))
        default:
            continue
        }
    }
}
```

The same definition can be used with `ChatParameters.tools`, `MessageParameters.tools`, and `ResponseParameters.tools`:

```swift
let chatTools: [ChatTool] = [.init(WeatherTool.self)]
let messageTools: [MessageTool] = [.init(WeatherTool.self)]
let responseTools: [ResponseTool] = [.init(WeatherTool.self)]
```

#### Request Option

```swift
func requestOption() throws {
    let params: ResponseParameters = .init(
        model: "your-model",
        input: "who are you?"
    )

    let response = try openAISyncClient.responses.create(
        parameters: params,
        requestOptions: .init(
            extra_body: [
                "": ""
            ],
            extra_headers: [
                "": ""
            ]
        )
    )
    print(response)
}
```

### Async Response

```swift
func openAIAsyncResponse() async throws {
    let response = try await openAIAsyncClient.responses.create(
        parameters: .init(
            model: "your-model",
            input: "who are you?"
        )
    )
    print(response.output_text)
}
```

### Decision

`decisions.create` accepts text or user-message input and returns answers in the same order as the request's questions. 
Where a question supports a `name`, it is the first initializer parameter. Predicate answers contain a probability;
 Choice and Score answers also include confidence and the probability distribution across their criteria.

```swift
func openAIAsyncDecision() async throws {
    let parameters: DecisionCreateParameters = .init(
        input: .string("I was charged twice. Please fix this ASAP."),
        model: "your-model",
        questions: [
            .predicate(name: "billing", instructions: "Is this ticket about billing?"),
            .choice(
                name: "tone",
                instructions: "What is the customer's tone?",
                choices: ["calm", "frustrated", "angry"]
            ),
            .score(
                name: "urgency",
                instructions: "How urgent is this ticket?",
                levels: ["can wait", "this week", "today"]
            ),
        ]
    )

    let result = try await openAIAsyncClient.decisions.create(parameters: parameters)
    for (question, answer) in zip(parameters.questions, result.answers) {
        switch (question, answer) {
        case (.predicate, .predicate(let predicate)):
            print(predicate.name as Any, predicate.probability)
        case (.choice, .choice(let choice)):
            print(choice.name as Any, choice.choice.value, choice.confidence)
        case (.score, .score(let score)):
            print(score.name as Any, score.score, score.confidence)
        case (_, .refusal(let refusal)):
            print("refused:", refusal.name as Any)
        default:
            print("unexpected answer:", question.type, answer.type)
        }
    }
}
```

### Stream

```swift
func openAIAsyncStream() async throws {
    let stream = try await openAIAsyncClient.responses.stream(
        parameters: .init(
            model: "your-model",
            input: "Tell me a short story."
        )
    )

    for try await chunk in stream {
        print(chunk)
    }
}
```

> **Warning**: The OpenAI sync client is experimental and intended for testing or quick verification. Prefer `AsyncOpenAI` in production.

```swift
func openAISyncStream() throws {
    let stream = try openAISyncClient.responses.stream(
        parameters: .init(
            model: "your-model",
            input: "Tell me a short story."
        )
    )

    try stream.forEach { chunk in
        print(chunk)
    }
}
```

### Chat

```swift
func openAIAsyncChat() async throws {
    let response = try await openAIAsyncClient.chat.completions.create(
        parameters: .init(
            model: "your-model",
            messages: [
                .user("Hello!")
            ]
        )
    )
    print(response.choices.first?.message.content ?? "No Content")
}

func openAIAsyncChatStream() async throws {
    let stream = try await openAIAsyncClient.chat.completions.stream(
        parameters: .init(
            model: "your-model",
            messages: [
                .user("Tell me a story.")
            ]
        )
    )

    for try await chunk in stream {
        if let content = chunk.choices.first?.delta.content {
            print(content, terminator: "")
        }
    }
}
```

### Embedding

```swift
func openAIAsyncEmbedding() async throws {
    let result = try await openAIAsyncClient.embeddings.create(
        parameters: .init(
            model: "your-embedding-model",
            input: "Hello",
            dimensions: 1024
        )
    )
    print(result.data.first?.embedding.count ?? 0)
}
```

### Audio

```swift
func openAIAsyncSpeech() async throws {
    let audio = try await openAIAsyncClient.audio.speech.create(
        parameters: .init(
            model: "your-tts-model",
            input: "Hello!",
            voice: "alloy",
            response_format: .wav
        )
    )
    try audio.write(to: URL(fileURLWithPath: "/tmp/hello.wav"))
}

func openAIAsyncSpeechStream() async throws {
    let stream = try await openAIAsyncClient.audio.speech.stream(
        parameters: .init(
            model: "your-tts-model",
            input: "Hello!",
            voice: "alloy",
            response_format: .wav
        )
    )

    for try await chunk in stream {
        print(chunk.count)
    }
}

func openAIAsyncTranscription() async throws {
    let result = try await openAIAsyncClient.audio.transcriptions.create(
        parameters: try .init(
            model: "your-asr-model",
            file: .init(url: URL(fileURLWithPath: "/path/to/audio.wav"))
        )
    )
    print(result)
}

func openAIAsyncTranscriptionStream() async throws {
    let stream = try await openAIAsyncClient.audio.transcriptions.stream(
        parameters: try .init(
            model: "your-asr-model",
            file: .init(url: URL(fileURLWithPath: "/path/to/audio.wav"))
        )
    )

    for try await chunk in stream {
        print(chunk)
    }
}
```

### Models

```swift
func openAIAsyncModels() async throws {
    let models = try await openAIAsyncClient.models.list()
    print(models.data)

    let model = try await openAIAsyncClient.models.retrieve(model: "your-model")
    print(model)

    _ = try await openAIAsyncClient.models.delete(model: "your-model")
}
```

### Completions

```swift
func openAIAsyncCompletions() async throws {
    let response = try await openAIAsyncClient.completions.create(
        parameters: .init(
            model: "your-model",
            prompt: "def fib(a):",
            suffix: "    return fib(a-1) + fib(a-2)",
            max_tokens: 128
        )
    )
    print(response.choices.first?.text ?? "No Content")
}

func openAIAsyncCompletionsStream() async throws {
    let stream = try await openAIAsyncClient.completions.stream(
        parameters: .init(
            model: "your-model",
            prompt: "def fib(a):"
        )
    )

    for try await chunk in stream {
        print(chunk)
    }
}
```

### Images

```swift
func openAIAsyncImageGenerate() async throws {
    let result = try await openAIAsyncClient.images.generate(
        parameters: .init(
            model: "your-image-model",
            prompt: "A cute cat on a sunny windowsill",
            size: "1280x1280"
        )
    )
    print(result)
}

func openAIAsyncImageGenerateStream() async throws {
    let stream = try await openAIAsyncClient.images.generateStream(
        parameters: .init(
            model: "your-image-model",
            prompt: "A cute cat on a sunny windowsill"
        )
    )

    for try await chunk in stream {
        print(chunk)
    }
}
```

### Files

```swift
func openAIAsyncFiles() async throws {
    let file = try await openAIAsyncClient.files.create(
        parameters: .init(
            file: try .init(url: URL(fileURLWithPath: "/path/to/file.txt")),
            purpose: "file-extract"
        )
    )
    print(file)

    let files = try await openAIAsyncClient.files.list(
        parameters: .init(limit: 5)
    )
    print(files.data)
    for try await file in files {
        print(file)
    }

    let retrieved = try await openAIAsyncClient.files.retrieve(file_id: file.id)
    print(retrieved)

    _ = try await openAIAsyncClient.files.delete(file_id: file.id)
}
```

### Uploads

```swift
func openAIAsyncUploads() async throws {
    let upload = try await openAIAsyncClient.uploads.create(
        parameters: .init(
            bytes: 1024,
            filename: "data.bin",
            mime_type: "application/octet-stream",
            purpose: "assistants"
        )
    )
    print(upload)

    let result = try await openAIAsyncClient.uploads.upload_file_chunked(
        parameters: .init(
            file: .data(Data(repeating: 0, count: 1024)),
            filename: "data.bin",
            mime_type: "application/octet-stream",
            purpose: "assistants"
        )
    )
    print(result)
}
```

### Videos

```swift
func openAIAsyncVideos() async throws {
    let video = try await openAIAsyncClient.videos.create(
        parameters: .init(
            model: "your-video-model",
            prompt: "A city timelapse"
        )
    )
    print(video)

    let videos = try await openAIAsyncClient.videos.list()
    for try await video in videos {
        print(video)
    }

    let detail = try await openAIAsyncClient.videos.retrieve(video_id: video.id)
    print(detail)

    _ = try await openAIAsyncClient.videos.delete(video_id: video.id)
}
```

### Realtime

```swift
func openAIAsyncRealtime() async throws {
    try await openAIAsyncClient.realtime.conntent(model: "your-realtime-model") { connection in
        for await event in connection {
            print(event)
        }
    }
}
```

### Beta Realtime

```swift
func openAIAsyncBetaRealtime() async throws {
    try await openAIAsyncClient.beta.realtime.conntent(model: "your-realtime-model") { connection in
        for await event in connection {
            print(event)
        }
    }
}
```

## Anthropic

### Anthropic Supported Resources

The following list is based on the top-level properties in `Sources/SimpleOpenAIKit/Clinet/Anthropic/Anthropic.swift`; `✅` means enabled, `❌` means still commented out and not yet supported. `AsyncAnthropic.swift` exposes the same namespace list in its Async variants.

| Namespace | Anthropic.swift Status | Primary Methods |
| --- | --- | --- |
| `models` | ✅ | `list`, `retrieve` |
| `completions` | ✅ | `create`, `stream` |
| `messages` | ✅ | `create`, `stream`, `count_tokens`, `parse` |
| `files` | ✅ | `create`, `list`, `retrieve`, `delete`, `download` |

### Anthropic Files

`create` uploads multipart form data. `list` yields file metadata items across pages, while
`download` returns the raw response body as `Data`. `workspace_id` is sent as a request header.

```swift
func anthropicFiles() async throws {
    let anthropic = AsyncAnthropic(api_key: "YOUR_ANTHROPIC_API_KEY")
    let file = try await anthropic.files.create(
        parameters: .init(
            file: try .init(url: URL(fileURLWithPath: "/path/to/file.pdf"))
        )
    )

    let files = try await anthropic.files.list(
        parameters: .init(limit: 20)
    )
    print(files.data)
    for try await item in files {
        print(item)
    }

    let metadata = try await anthropic.files.retrieve(file_id: file.id)
    let content: Data = try await anthropic.files.download(file_id: file.id)
    print(metadata, content.count)

    _ = try await anthropic.files.delete(file_id: file.id)
}
```

### Message

```swift
func anthropicMessageStream() async throws {
    let anthropic = AsyncAnthropic(api_key: "YOUR_ANTHROPIC_API_KEY")
    let stream = try await anthropic.messages.stream(
        parameters: .init(
            model: "your-anthropic-model",
            messages: [
                .init(role: .user, content: "Tell me a short story.")
            ],
            max_tokens: 1024
        )
    )

    for try await chunk in stream {
        print(chunk)
    }
}
```

## TypeSafe

### TypeSafe Supported Resources

The following list is based on the top-level properties in `Sources/SimpleOpenAIKit/Clinet/TypeSafe/TypeSafeClient.swift`; `✅` means enabled, `❌` means still commented out and not yet supported. `AsyncTypeSafeClient.swift` exposes the same namespace list in its Async variants.

| Namespace | TypeSafeClient.swift Status | Primary Methods |
| --- | --- | --- |
| `systemOne` | ✅ | `system_one` |
| `models` | ✅ | `list` |

`systemOne` stays module-internal and is bridged onto the client, so the call reads `client.system_one(parameters:)`. A client is built with `api_key`, and every request falls back to the client's `model` (default `jev-latest`) unless `SystemOneParameters.model` names one itself. `base_url` defaults to `https://api.typesafe.ai`.

### System One

One `state` is evaluated against a map of typed questions in a single request, and the answers come back under the same keys. Independent questions run in parallel; code keeps the workflow and reads the probabilities.

```swift
func typeSafeSystemOne() async throws {
    let client = AsyncTypeSafeClient(api_key: "YOUR_TYPESAFE_API_KEY")
    let response = try await client.system_one(
        parameters: .init(
            state: ["document": "I was charged twice. Please fix this ASAP."],
            questions: [
                "billing": .noul(instructions: "Is this ticket about billing?"),
                "tone": .choice(
                    instructions: "What is the customer's tone?",
                    criteria: ["calm": nil, "frustrated": nil, "angry": nil]
                ),
                "urgency": .score(
                    instructions: "How urgent is this ticket?",
                    criteria: ["can wait", "this week", "today"]
                ),
            ]
        )
    )

    print(response.nouls["billing"]?.noul as Any)
    print(response.choices["tone"]?.choice ?? "None")
    print(response.scores["urgency"]?.score as Any)
}
```

`nouls`, `choices` and `scores` group the answers by question kind, `answers` keeps every answer under its question key, and `usage` carries the token counts. A Score answer also exposes `probability(forLevel:)`, `legend(forLevel:)` and `levels`; Choice and Score answers carry `confidence`, a Noul answer carries none because its probability already holds the uncertainty.

#### System One Images

System One image requests require the `TypeSafe-Danger-Zone-Images: true` header. Add it to
`default_headers` when creating the client so every call uses the same configuration:

```swift
func typeSafeSystemOneImage(imageURL: URL) async throws {
    let client = AsyncTypeSafeClient(
        api_key: "YOUR_TYPESAFE_API_KEY",
        default_headers: [
            "TypeSafe-Danger-Zone-Images": "true"
        ]
    )

    let image = try TypeSafeImage(url: imageURL)
    let response = try await client.system_one(
        parameters: .init(
            model: "jev-1.14.0",
            state: [
                "Inspect the cup shown in this image.",
                .image(image),
            ],
            questions: [
                "damaged": .noul(
                    instructions: "Is the cup broken or damaged?"
                ),
            ]
        )
    )

    print(response.nouls["damaged"]?.noul as Any)
}
```

`TypeSafeImage(url:)` uploads the image as a multipart file. 
To send image data directly in JSON,use `TypeSafeImage(base64:format:)`; the same required header applies.
