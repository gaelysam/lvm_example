-- Run in server environment

-- Set singlenode mapgen (air nodes only).
-- Disable the engine lighting calculation since that will be done for a
-- mapchunk of air nodes and will be incorrect after we place nodes.
core.set_mapgen_setting("mg_name", "singlenode", true)
core.set_mapgen_setting("mg_flags", "nolight", true)

-- Register script to be run in mapgen environment
core.register_mapgen_script(core.get_modpath(core.get_current_modname()) .. "/mapgen.lua")
