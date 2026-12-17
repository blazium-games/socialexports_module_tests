extends AutoworkTest

const EXPECTED_NOT_READY_ERROR := "Discord not ready. Listen to is_ready."

var _client: DiscordEmbeddedAppClient


func _before_each() -> void:
	note_orphan_baseline()
	_client = DiscordEmbeddedAppClient.new()
	add_child_autofree(_client)


func _after_each() -> void:
	_client = null
	free_all()
	assert_no_new_orphans("No orphan instances should remain after DiscordEmbeddedAppClient test")


func _assert_not_ready_response(resp: DiscordEmbeddedAppResponse, label: String) -> void:
	assert_not_null(resp, "%s should return a DiscordEmbeddedAppResponse" % label)
	assert_is(resp, "DiscordEmbeddedAppResponse")
	var result: DiscordEmbeddedAppResult = await resp.finished
	assert_not_null(result, "%s finished signal should emit a DiscordEmbeddedAppResult" % label)
	assert_is(result, "DiscordEmbeddedAppResult")
	assert_true(result.has_error(), "%s should report error outside Discord environment" % label)
	assert_eq(result.get_error(), EXPECTED_NOT_READY_ERROR, "%s error message should match" % label)
	assert_eq(result.error, EXPECTED_NOT_READY_ERROR, "%s error property should match" % label)
	assert_typeof(result.get_data(), TYPE_DICTIONARY, "%s data should be a Dictionary" % label)
	assert_eq(result.get_data().size(), 0, "%s data should be empty on error" % label)


func test_off_environment_detection_and_default_properties() -> void:
	assert_false(_client.is_discord_environment(), "Should not report Discord environment in headless desktop")
	assert_eq(_client.get_sdk_version(), "1.9.0", "Default SDK version should be 1.9.0")
	assert_eq(_client.sdk_version, "1.9.0")

	assert_eq(_client.get_user_id(), "")
	assert_eq(_client.user_id, "")
	assert_eq(_client.get_client_id(), "")
	assert_eq(_client.client_id, "")
	assert_eq(_client.get_user_instance_id(), "")
	assert_eq(_client.user_instance_id, "")
	assert_eq(_client.get_custom_id(), "")
	assert_eq(_client.custom_id, "")
	assert_eq(_client.get_referrer_id(), "")
	assert_eq(_client.referrer_id, "")
	assert_eq(_client.get_platform(), "")
	assert_eq(_client.platform, "")
	assert_eq(_client.get_guild_id(), "")
	assert_eq(_client.guild_id, "")
	assert_eq(_client.get_channel_id(), "")
	assert_eq(_client.channel_id, "")
	assert_eq(_client.get_location_id(), "")
	assert_eq(_client.location_id, "")
	assert_eq(_client.get_mobile_app_version(), "")
	assert_eq(_client.mobile_app_version, "")
	assert_eq(_client.get_frame_id(), "")
	assert_eq(_client.frame_id, "")


func test_signals_exist() -> void:
	var expected_signals := [
		"log_updated",
		"error",
		"voice_state_update",
		"speaking_start",
		"speaking_stop",
		"activity_layout_mode_update",
		"orientation_update",
		"thermal_state_update",
		"activity_instance_participants_update",
		"entitlement_create",
		"current_guild_member_update",
		"current_user_update",
	]
	for sig_name in expected_signals:
		assert_has_signal(_client, sig_name, "DiscordEmbeddedAppClient should have signal '%s'" % sig_name)


func test_response_and_result_defaults() -> void:
	var resp: DiscordEmbeddedAppResponse = DiscordEmbeddedAppResponse.new()
	assert_has_signal(resp, "finished", "DiscordEmbeddedAppResponse should have 'finished' signal")

	var res: DiscordEmbeddedAppResult = DiscordEmbeddedAppResult.new()
	assert_false(res.has_error(), "Fresh result should not have error")
	assert_eq(res.get_error(), "", "Fresh result error should be empty")
	assert_eq(res.error, "")
	assert_eq(res.get_data(), {}, "Fresh result data should be empty Dictionary")
	assert_eq(res.data, {})


func test_is_ready_returns_pending_response_off_host() -> void:
	var ready_a: DiscordEmbeddedAppResponse = _client.is_ready()
	var ready_b: DiscordEmbeddedAppResponse = _client.is_ready()
	assert_not_null(ready_a, "is_ready() should return a valid response")
	assert_is(ready_a, "DiscordEmbeddedAppResponse")
	assert_same(ready_a, ready_b, "While not ready, is_ready() should return the same pending ready_response")


func test_auth_methods_return_not_ready_error() -> void:
	await _assert_not_ready_response(_client.authenticate("dummy_token"), "authenticate")
	await _assert_not_ready_response(_client.authorize("code", "state_xyz", "none", ["identify", "guilds"]), "authorize")


func test_logging_and_hardware_methods_return_not_ready_error() -> void:
	await _assert_not_ready_response(_client.capture_log("info", "headless smoke"), "capture_log")
	await _assert_not_ready_response(_client.encourage_hardware_acceleration(), "encourage_hardware_acceleration")


func test_channel_and_participant_methods_return_not_ready_error() -> void:
	await _assert_not_ready_response(_client.get_channel("123456789"), "get_channel")
	await _assert_not_ready_response(_client.get_channel_permissions(), "get_channel_permissions")
	await _assert_not_ready_response(_client.get_instance_connected_participants(), "get_instance_connected_participants")
	await _assert_not_ready_response(_client.get_platform_behaviours(), "get_platform_behaviours")


func test_purchase_and_entitlement_methods_return_not_ready_error() -> void:
	await _assert_not_ready_response(_client.get_entitlements(), "get_entitlements")
	await _assert_not_ready_response(_client.get_skus(), "get_skus")
	await _assert_not_ready_response(_client.start_purchase("sku_pack_01", "pid_01"), "start_purchase")


func test_media_and_dialog_methods_return_not_ready_error() -> void:
	await _assert_not_ready_response(_client.initiate_image_upload(), "initiate_image_upload")
	await _assert_not_ready_response(_client.open_external_link("https://blazium.app"), "open_external_link")
	await _assert_not_ready_response(_client.open_invite_dialog(), "open_invite_dialog")
	await _assert_not_ready_response(_client.open_share_moment_dialog("https://blazium.app/share.png"), "open_share_moment_dialog")


func test_activity_config_orientation_and_locale_methods_return_not_ready_error() -> void:
	await _assert_not_ready_response(_client.set_activity({"details": "Playing", "state": "In Lobby"}), "set_activity")
	await _assert_not_ready_response(_client.set_config(true), "set_config")
	await _assert_not_ready_response(
		_client.set_orientation_lock_state(
			DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_UNLOCKED,
			DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_PORTRAIT,
			DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_LANDSCAPE
		),
		"set_orientation_lock_state"
	)
	await _assert_not_ready_response(_client.user_settings_get_locale(), "user_settings_get_locale")


func test_close_emits_log_updated_safely_off_host() -> void:
	watch_signal(_client, "log_updated")
	_client.close(1000, "Normal closure")
	assert_signal_emit_count(_client, "log_updated", 1, "close() should emit log_updated once")
	var params: Array = get_signal_parameters(_client, "log_updated", 0)
	assert_eq(params[0], "send_message")
	assert_string_contains(params[1], "Normal closure")


func test_subscribe_to_all_events_emits_log_updated_for_each_event() -> void:
	watch_signal(_client, "log_updated")
	_client.subscribe_to_all_events()
	assert_signal_emit_count(_client, "log_updated", 10, "subscribe_to_all_events() should send 10 SUBSCRIBE frames")
