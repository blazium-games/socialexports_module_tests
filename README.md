# socialexports_module_tests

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
