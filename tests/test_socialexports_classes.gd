extends AutoworkTest


func _before_each() -> void:
	note_orphan_baseline()


func _after_each() -> void:
	free_all()
	assert_no_new_orphans("No orphan instances should remain after socialexports class test")


func test_third_party_client_is_registered_abstract_node() -> void:
	assert_true(ClassDB.class_exists("ThirdPartyClient"), "ThirdPartyClient should be registered")
	assert_true(ClassDB.is_parent_class("ThirdPartyClient", "Node"), "ThirdPartyClient should inherit Node")
	assert_false(ClassDB.can_instantiate("ThirdPartyClient"), "ThirdPartyClient should be abstract")


func test_discord_classes_registered_and_instantiable() -> void:
	assert_true(ClassDB.class_exists("DiscordEmbeddedAppClient"), "DiscordEmbeddedAppClient should be registered")
	assert_true(ClassDB.is_parent_class("DiscordEmbeddedAppClient", "ThirdPartyClient"), "DiscordEmbeddedAppClient should inherit ThirdPartyClient")
	assert_true(ClassDB.can_instantiate("DiscordEmbeddedAppClient"), "DiscordEmbeddedAppClient should be instantiable")

	assert_true(ClassDB.class_exists("DiscordEmbeddedAppResponse"), "DiscordEmbeddedAppResponse should be registered")
	assert_true(ClassDB.is_parent_class("DiscordEmbeddedAppResponse", "RefCounted"), "DiscordEmbeddedAppResponse should inherit RefCounted")
	assert_true(ClassDB.can_instantiate("DiscordEmbeddedAppResponse"), "DiscordEmbeddedAppResponse should be instantiable")

	assert_true(ClassDB.class_exists("DiscordEmbeddedAppResult"), "DiscordEmbeddedAppResult should be registered")
	assert_true(ClassDB.is_parent_class("DiscordEmbeddedAppResult", "RefCounted"), "DiscordEmbeddedAppResult should inherit RefCounted")
	assert_true(ClassDB.can_instantiate("DiscordEmbeddedAppResult"), "DiscordEmbeddedAppResult should be instantiable")

	var client: DiscordEmbeddedAppClient = DiscordEmbeddedAppClient.new()
	add_child_autofree(client)
	assert_is(client, "ThirdPartyClient")
	assert_is(client, "Node")

	var resp: DiscordEmbeddedAppResponse = DiscordEmbeddedAppResponse.new()
	assert_not_null(resp)
	assert_is(resp, "RefCounted")

	var res: DiscordEmbeddedAppResult = DiscordEmbeddedAppResult.new()
	assert_not_null(res)
	assert_is(res, "RefCounted")


func test_youtube_classes_registered_and_instantiable() -> void:
	assert_true(ClassDB.class_exists("YoutubePlayablesClient"), "YoutubePlayablesClient should be registered")
	assert_true(ClassDB.is_parent_class("YoutubePlayablesClient", "ThirdPartyClient"), "YoutubePlayablesClient should inherit ThirdPartyClient")
	assert_true(ClassDB.can_instantiate("YoutubePlayablesClient"), "YoutubePlayablesClient should be instantiable")

	assert_true(ClassDB.class_exists("YoutubePlayablesResponse"), "YoutubePlayablesResponse should be registered")
	assert_true(ClassDB.is_parent_class("YoutubePlayablesResponse", "RefCounted"), "YoutubePlayablesResponse should inherit RefCounted")
	assert_true(ClassDB.can_instantiate("YoutubePlayablesResponse"), "YoutubePlayablesResponse should be instantiable")

	assert_true(ClassDB.class_exists("YoutubePlayablesResult"), "YoutubePlayablesResult should be registered")
	assert_true(ClassDB.is_parent_class("YoutubePlayablesResult", "RefCounted"), "YoutubePlayablesResult should inherit RefCounted")
	assert_true(ClassDB.can_instantiate("YoutubePlayablesResult"), "YoutubePlayablesResult should be instantiable")

	var client: YoutubePlayablesClient = YoutubePlayablesClient.new()
	add_child_autofree(client)
	assert_is(client, "ThirdPartyClient")

	var resp: YoutubePlayablesResponse = YoutubePlayablesResponse.new()
	assert_not_null(resp)

	var res: YoutubePlayablesResult = YoutubePlayablesResult.new()
	assert_not_null(res)


func test_react_client_registered_and_instantiable() -> void:
	assert_true(ClassDB.class_exists("ReactClient"), "ReactClient should be registered")
	assert_true(ClassDB.is_parent_class("ReactClient", "ThirdPartyClient"), "ReactClient should inherit ThirdPartyClient")
	assert_true(ClassDB.can_instantiate("ReactClient"), "ReactClient should be instantiable")

	var client: ReactClient = ReactClient.new()
	add_child_autofree(client)
	assert_is(client, "ThirdPartyClient")
	assert_is(client, "Node")


func test_discord_orientation_lock_state_enum_constants() -> void:
	assert_eq(DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_UNHANDLED, -1)
	assert_eq(DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_UNLOCKED, 1)
	assert_eq(DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_PORTRAIT, 2)
	assert_eq(DiscordEmbeddedAppClient.DISCORD_EMBEDDED_APP_ORIENTATION_LOCK_STATE_LANDSCAPE, 3)
