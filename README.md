# sound-ci-helpers

Helpers for getting a virtual sound card running on CIs.

Usage as GH action:
```
uses: LABSN/sound-ci-helpers@v1
```

## What you get

| Runner | Default output | How to record what it plays |
| --- | --- | --- |
| Linux | PulseAudio's `auto_null` ("Dummy Output") | Record from the default input, `auto_null.monitor` |
| Windows | `Speakers (VB-Audio Virtual Cable)` | Record from the default input, `CABLE Output (VB-Audio Virtual Cable)`, or use WASAPI loopback |
| macOS | `Apple Virtual Sound Device` on Apple silicon, `Null Audio Device` on Intel | Not set up |
