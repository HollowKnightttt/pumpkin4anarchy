return {
	name = "P4A",
	description = "PumpkinMC Plugin For Anarchy Server",
	version = "1.0.0",
	author = "PLua",

	on_enable = function()
		pumpkin.log.info("pumpkin4anarchy plugin enabled!")

		local listener_id = pumpkin.events.register_listener("player_join", function(event)
			pumpkin.log.info("Player joined: " .. event.player_name)
			pumpkin.server.broadcast_message("Welcome to Hell, " .. event.player_name .. ".")
		end)

		_G.player_join_listener = listener_id
		pumpkin.log.info("Registered player_join event listener: " .. listener_id)
	end,

	on_disable = function()
		pumpkin.log.info("h")

		if _G.player_join_listener then
			pumpkin.events.unregister_listener("player_join", _G.player_join_listener)
			pumpkin.log.info("Unregistered player_join event listener: " .. _G.player_join_listener)
			_G.player_join_listener = nil
		end
	end,
}
