extends AutoworkTest

var _client: ReactClient


func _before_each() -> void:
	note_orphan_baseline()
	_client = ReactClient.new()
	add_child_autofree(_client)


func _after_each() -> void:
	_client = null
	free_all()
	assert_no_new_orphans("No orphan instances should remain after ReactClient test")


func test_default_properties_and_accessors() -> void:
	assert_eq(_client.get_app_key(), "", "app_key should default to empty string")
	assert_eq(_client.app_key, "")
	assert_eq(_client.get_allowed_origin(), "*", "allowed_origin should default to '*'")
	assert_eq(_client.allowed_origin, "*")

	_client.set_app_key("secret_key_123")
	assert_eq(_client.get_app_key(), "secret_key_123")
	assert_eq(_client.app_key, "secret_key_123")

	_client.app_key = "updated_key"
	assert_eq(_client.get_app_key(), "updated_key")

	_client.set_allowed_origin("https://app.blazium.app")
	assert_eq(_client.get_allowed_origin(), "https://app.blazium.app")
	assert_eq(_client.allowed_origin, "https://app.blazium.app")

	_client.allowed_origin = "https://example.org"
	assert_eq(_client.get_allowed_origin(), "https://example.org")


func test_signal_and_methods_exist() -> void:
	assert_has_signal(_client, "on_react_event")
	assert_has_method(_client, "emit_to_react")
	assert_has_method(_client, "_on_message")


func test_emit_to_react_safe_off_web() -> void:
	watch_signal(_client, "on_react_event")
	_client.emit_to_react("ping")
	_client.emit_to_react("player_ready", {"level": 2, "coins": 50})
	assert_signal_not_emitted(_client, "on_react_event", "emit_to_react should not emit on_react_event locally")


func test_on_message_ignores_invalid_inputs_safely() -> void:
	watch_signal(_client, "on_react_event")
	_client._on_message([])
	_client._on_message([null])
	_client._on_message(["not_a_js_object"])
	_client._on_message([{"origin": "https://example.org", "data": "{}"}])
	assert_signal_not_emitted(_client, "on_react_event", "Invalid _on_message inputs should be ignored safely")
