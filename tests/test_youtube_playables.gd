extends AutoworkTest

const EXPECTED_OFF_ENV_ERROR := "Not in Youtube Playables environment."

var _client: YoutubePlayablesClient


func _before_each() -> void:
	note_orphan_baseline()
	_client = YoutubePlayablesClient.new()
	add_child_autofree(_client)


func _after_each() -> void:
	_client = null
	free_all()
	assert_no_new_orphans("No orphan instances should remain after YoutubePlayablesClient test")


func _assert_off_env_response(resp: YoutubePlayablesResponse, label: String) -> void:
	assert_not_null(resp, "%s should return a YoutubePlayablesResponse" % label)
	assert_is(resp, "YoutubePlayablesResponse")
	var result: YoutubePlayablesResult = await resp.finished
	assert_not_null(result, "%s finished signal should emit a YoutubePlayablesResult" % label)
	assert_is(result, "YoutubePlayablesResult")
	assert_true(result.has_error(), "%s should report error outside YouTube environment" % label)
	assert_eq(result.get_error(), EXPECTED_OFF_ENV_ERROR, "%s error text should match" % label)
	assert_eq(result.error, EXPECTED_OFF_ENV_ERROR, "%s error property should match" % label)
	assert_eq(result.get_data(), "", "%s data should be empty on error" % label)


func test_off_environment_detection_and_defaults() -> void:
	assert_false(_client.is_youtube_environment(), "Should not report YouTube environment in headless desktop")
	assert_true(_client.is_audio_enabled(), "Audio should default to enabled")
	assert_eq(_client.get_sdk_version(), "", "SDK version should be empty outside YouTube environment")


func test_signals_exist() -> void:
	assert_has_signal(_client, "audio_enabled_change")
	assert_has_signal(_client, "pause")
	assert_has_signal(_client, "resume")


func test_log_methods_safe_off_environment() -> void:
	_client.log_error()
	_client.log_warning()
	pass_test("log_error() and log_warning() executed safely off-environment")


func test_audio_pause_and_resume_bridge_emitters() -> void:
	watch_signals(_client)

	_client._emit_audio_enabled_change([false])
	assert_false(_client.is_audio_enabled(), "is_audio_enabled() should reflect false after callback")
	assert_signal_emitted_with_parameters(_client, "audio_enabled_change", [false], 0)

	_client._emit_audio_enabled_change([true])
	assert_true(_client.is_audio_enabled(), "is_audio_enabled() should reflect true after callback")
	assert_signal_emitted_with_parameters(_client, "audio_enabled_change", [true], 1)

	_client._emit_pause()
	assert_signal_emit_count(_client, "pause", 1)

	_client._emit_resume()
	assert_signal_emit_count(_client, "resume", 1)


func test_response_and_result_defaults_and_signal_finish() -> void:
	var res: YoutubePlayablesResult = YoutubePlayablesResult.new()
	assert_false(res.has_error(), "Fresh result should not have error")
	assert_eq(res.get_error(), "")
	assert_eq(res.get_data(), "")

	var resp_ok: YoutubePlayablesResponse = YoutubePlayablesResponse.new()
	assert_has_signal(resp_ok, "finished")
	watch_signal(resp_ok, "finished")
	resp_ok._signal_finish(['{"data":"en-US","error":""}'])
	assert_signal_emit_count(resp_ok, "finished", 1)
	var ok_params: Array = get_signal_parameters(resp_ok, "finished", 0)
	var ok_result: YoutubePlayablesResult = ok_params[0]
	assert_false(ok_result.has_error(), "Parsed success payload should not have error")
	assert_eq(ok_result.get_data(), "en-US")
	assert_eq(ok_result.get_error(), "")

	var resp_err: YoutubePlayablesResponse = YoutubePlayablesResponse.new()
	watch_signal(resp_err, "finished")
	resp_err._signal_finish(['{"data":"","error":"quota_exceeded"}'])
	assert_signal_emit_count(resp_err, "finished", 1)
	var err_params: Array = get_signal_parameters(resp_err, "finished", 0)
	var err_result: YoutubePlayablesResult = err_params[0]
	assert_true(err_result.has_error(), "Parsed error payload should report has_error()")
	assert_eq(err_result.get_error(), "quota_exceeded")
	assert_eq(err_result.get_data(), "")


func test_data_score_content_and_language_apis_off_environment() -> void:
	await _assert_off_env_response(_client.load_data(), "load_data")
	await _assert_off_env_response(_client.save_data('{"stage":3}'), "save_data")
	await _assert_off_env_response(_client.send_score(12500), "send_score")
	await _assert_off_env_response(_client.open_yt_content("dQw4w9WgXcQ"), "open_yt_content")
	await _assert_off_env_response(_client.get_language(), "get_language")
