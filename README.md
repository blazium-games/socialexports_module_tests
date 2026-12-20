# socialexports_module_tests

<p align="center"><img src=".github/readme/card.png" width="100%" alt="Social exports module tests for Blazium Engine"></p>

**Social exports:** Ship as a Discord Activity or a YouTube Playable, with each platform's SDK client.

Main classes: `DiscordEmbeddedAppClient`, `YoutubePlayablesClient`.

## Watch it run

<a href="https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-socialexports-walkthrough.mp4"><img src=".github/readme/results.png" width="100%" alt="The Social exports tests running on Blazium 0.9.83"></a>

Recorded on 2026-12-19 with the released Blazium 0.9.83 editor for Windows (Godot 4.8 line): **27 tests, 367 checks, none failing.** [Watch the walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-socialexports-walkthrough.mp4) (28 s). It shows the test files, the code of one test and the real run, with nothing typed by hand.

Run the same tests yourself from this folder. The [Blazium CLI](https://blazium.app/download/cli) downloads the exact editor version and gives you its path, so you test on the same build as the recording:

```bash
blazium-cli install 0.9.83
"$(blazium-cli editors path 0.9.83)" --headless --path . -s run_tests.gd
```

In PowerShell:

```powershell
blazium-cli install 0.9.83
& (blazium-cli editors path 0.9.83) --headless --path . -s run_tests.gd
```

To try another build, install it by version number (`blazium-cli install <version>`) and pass that number to `editors path`. `blazium-cli editors` lists what you have installed.

Read more: [Social exports on the Blazium blog](https://blazium.app/news/blazium-youtube-playables-integration).

Autowork test suite for the Blazium `socialexports` module.

## Supported Engine Branches

- `blazium-dev` (Blazium 4.3)
- `blazium_4.8` (Blazium 4.8)

## Running Locally

```bash
blazium --headless --path . -s run_tests.gd
```

With JUnit output:

```bash
blazium --headless --path . -s run_tests.gd --aw-junit=results/junit.xml
```

## Test Coverage

| Test File | Classes Covered | Scope |
|-----------|-----------------|-------|
| `tests/test_socialexports_classes.gd` | `ThirdPartyClient`, `DiscordEmbeddedAppClient`, `DiscordEmbeddedAppResponse`, `DiscordEmbeddedAppResult`, `YoutubePlayablesClient`, `YoutubePlayablesResponse`, `YoutubePlayablesResult`, `ReactClient` | `ClassDB` registration, abstract/instantiable checks, inheritance hierarchy, `DiscordEmbeddedAppOrientationLockState` enum values |
| `tests/test_discord_embedded_app.gd` | `DiscordEmbeddedAppClient`, `DiscordEmbeddedAppResponse`, `DiscordEmbeddedAppResult` | Off-environment detection (`is_discord_environment`), default properties, all 12 signals, `is_ready()`, deferred error responses across all 19 async APIs (auth, logging, hardware acceleration, channels, participants, entitlements/SKUs/purchases, media/dialogs, activity/config/orientation/locale), `close()`, `subscribe_to_all_events()` |
| `tests/test_youtube_playables.gd` | `YoutubePlayablesClient`, `YoutubePlayablesResponse`, `YoutubePlayablesResult` | Off-environment detection (`is_youtube_environment`), `is_audio_enabled()`, `get_sdk_version()`, `log_error()`/`log_warning()`, audio/pause/resume signal emitters, `_signal_finish` JSON parsing (success & error), deferred error responses for `load_data`, `save_data`, `send_score`, `open_yt_content`, `get_language` |
| `tests/test_react_client.gd` | `ReactClient` | `app_key` and `allowed_origin` properties/accessors, `on_react_event` signal, safe non-web `emit_to_react` invocation, invalid `_on_message` input handling |
