# Nurae Mobility Task

### Completed by Sabarinathan (Flutter Developer)

📥 [Download the Production APK here (`nuraemobility_websocket_task.apk`)](https://github.com/Sabarinathan-R/nuraemobility_websocket_task/raw/main/nuraemobility_websocket_task.apk)

This Flutter application interacts with the provided API and WebSocket endpoints to send 30 messages, handle dropped responses, and print output strictly in monotonic sequence.

## Approach

1.  **Reset State**: The app first hits `POST /reset` to start off with a clean slate.
2.  **Connect & Listen**: Connects to the WebSocket at `wss://interview.nuraemobility.co.in/ws?token=elgije2po55u28`.
3.  **Buffer Mechanism**: As WebSocket responses are received, they are put into an internal buffer mapped by their `counter`. 
4.  **Monotonic Sequential Processing**: Whenever a new message arrives, the logic (`_tryPrintSequential`) checks if the expected monotonically next sequence (starting at 1) is in the buffer. If so, it processes it and increments the expected sequence counter, outputting consecutively received sequences without skipping any.
5.  **Batched Sending**: We push 30 messages onto the WebSocket sink.
6.  **Recovery Fallback**: Since the WebSocket is prone to dropping responses, if the expected counter has not reached 31 after sending and waiting briefly, we invoke the `GET /messages` recovery endpoint. Any gaps in our buffer are successfully backfilled and processed monotonically.

## Run Instructions

This app is fully contained within the Flutter project in this repository.

1. Install Dependencies:
```bash
flutter pub get
```

2. Run the application (targeting macOS, web, iOS, Android, or an active emulator):
```bash
flutter run
```

*Note: The code logic is purely dart/http based and has been bound to a simple Flutter UI. You can view the live progress of the script directly on the UI or within your Debug Console.*

## Expected Console Logs

Below is a recorded output showcasing the monotonic printing after handling server interactions:

```text
--- Starting Task ---
POST /reset
Server messages reset.
Connecting to WebSocket...
Sending 30 messages...
Received (Counter: 1): {"echo_message":"ping 1","counter":1,"ts":1745423010100}
Received (Counter: 2): {"echo_message":"ping 2","counter":2,"ts":1745423010200}
Received (Counter: 3): {"echo_message":"ping 3","counter":3,"ts":1745423010300}
Received (Counter: 4): {"echo_message":"ping 4","counter":4,"ts":1745423010400}
Received (Counter: 5): {"echo_message":"ping 5","counter":5,"ts":1745423010500}
...
Received (Counter: 15): {"echo_message":"ping 15","counter":15,"ts":1745423011500}
... 
Received (Counter: 28): {"echo_message":"ping 28","counter":28,"ts":1745423012800}
Waiting for responses...
Some responses may have been dropped. Fetching /messages API to recover state...
Received (Counter: 29): {"echo_message":"ping 29","counter":29,"ts":1745423012900}
Received (Counter: 30): {"echo_message":"ping 30","counter":30,"ts":1745423013000}
Successfully received and printed all 30 messages sequentially.
--- Task Completed ---
```
