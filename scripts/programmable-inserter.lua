---@namespace PyCoalProcessing
---@type PyCoalProcessingStorage
storage = storage --[[@as PyCoalProcessingStorage]]

---@class (partial) PyCoalProcessingStorage
---@field programmable_inserters table<uint,ProgrammableInserterData?>

---@class ProgrammableInserterData
---@field inserter LuaEntity
---@field pickup_target LuaEntity?
---@field pickup_target_inventory defines.inventory?
---@field drop_target LuaEntity?
---@field drop_target_inventory defines.inventory?

-- save a list of all valid targets, valid inventories for that target, and associated locale key for that inventory
local proxy_targets = {
    ["furnace"] = {
        input = defines.inventory.crafter_input,
        output = defines.inventory.crafter_output,
        fuel = defines.inventory.fuel,
        burnt_result = defines.inventory.burnt_result,
        modules = defines.inventory.crafter_modules,
        trash = defines.inventory.crafter_trash,
    },
    ["assembling-machine"] = {
        input = defines.inventory.crafter_input,
        output = defines.inventory.crafter_output,
        fuel = defines.inventory.fuel,
        burnt_result = defines.inventory.burnt_result,
        modules = defines.inventory.crafter_modules,
        trash = defines.inventory.crafter_trash,
        dump = defines.inventory.assembling_machine_dump,
    },
    ["rocket-silo"] = {
        input = defines.inventory.crafter_input,
        output = defines.inventory.crafter_output,
        fuel = defines.inventory.fuel,
        burnt_result = defines.inventory.burnt_result,
        modules = defines.inventory.crafter_modules,
        trash = defines.inventory.rocket_silo_trash,
        cargo = defines.inventory.rocket_silo_rocket,
    },
    ["agricultural-tower"] = {
        input = defines.inventory.agricultural_tower_input,
        output = defines.inventory.agricultural_tower_output,
        modules = defines.inventory.agricultural_tower_modules,
    },
    ["lab"] = {
        input = defines.inventory.lab_input,
        trash = defines.inventory.lab_trash,
        fuel = defines.inventory.fuel,
        burnt_result = defines.inventory.burnt_result,
        modules = defines.inventory.lab_modules,
    },
    ["mining-drill"] = {
        fuel = defines.inventory.fuel,
        burnt_result = defines.inventory.burnt_result,
        modules = defines.inventory.mining_drill_modules,
    },
    ["car"] = {
        cargo = defines.inventory.car_trunk,
        fuel = defines.inventory.fuel,
    },
    ["default"] = {
        input = defines.inventory.crafter_input,
        output = defines.inventory.crafter_output,
        fuel = defines.inventory.fuel,
        burnt_result = defines.inventory.burnt_result,
        modules = defines.inventory.crafter_modules,
        trash = defines.inventory.crafter_trash,
        dump = defines.inventory.assembling_machine_dump,
        cargo = defines.inventory.car_trunk,
    },
}

local selection_indices = {
    input = {
        default = 1,
        cargo = 2,
        input = 3,
        fuel = 4,
        modules = 5,
    },
    output = {
        default = 1,
        cargo = 2,
        output = 3,
        burnt_result = 4,
        modules = 5,
        trash = 6,
        dump = 7,
    },
}

local function valid(metadata_index)
    local metadata = storage.programmable_inserters[metadata_index]
    -- if not valid, then remove entities (will most always be inserters being invalid)
    if not metadata then return true end
    if not metadata.inserter.valid or (metadata.pickup_target and not metadata.pickup_target.valid) or (metadata.drop_target and not metadata.drop_target.valid) then
        py.log.warning(string.format("Found invalid inserter metadata at index %i. dump:\n%s", metadata_index, serpent.block(storage.programmable_inserters[metadata_index])), "pYcoalprocessing programmable inserters")
        if metadata.drop_target or metadata.pickup_target then
            game.print("Invalid programmable inserter data found. BEFORE SAVING, consider submitting a copy of your current save to the tracking issue: https://github.com/pyanodon/pybugreports/issues/1562")
        else
            py.log.warning("Since only the inserter was noted as invalid, the user has not been informed.", "pYcoalprocessing programmable inserters")
        end
        if metadata.pickup_target and metadata.pickup_target.valid then metadata.pickup_target.destroy() end
        if metadata.drop_target and metadata.drop_target.valid then metadata.drop_target.destroy() end
        storage.programmable_inserters[metadata_index] = nil
        return false
    end
    return true
end

py.on_event(py.events.on_init(), function(event)
    storage.programmable_inserters = storage.programmable_inserters or {}
    for index in pairs(storage.programmable_inserters) do
        valid(index)
    end
end)

local function update_targets(inserter)
    if not inserter or not storage.programmable_inserters[inserter.unit_number] or not valid(inserter.unit_number) then return end
    local metadata = storage.programmable_inserters[inserter.unit_number]
    if not metadata.drop_target and not metadata.pickup_target then
        storage.programmable_inserters[inserter.unit_number] = nil
        return -- clear data, its no longer required
    end
    for index, entity in pairs{
        drop_target = metadata.drop_target,
        pickup_target = metadata.pickup_target,
    } do
        -- move proxy to new target position
        entity.teleport(inserter[index:sub(1, -7) .. "position"])

        for _, target in pairs(entity.surface.find_entities_filtered{
            position = entity.position,
            type = {
                "furnace",
                "assembling-machine",
                "lab",
                "mining-drill",
                "car",
                "agricultural-tower",
                "rocket-silo",
            },
        }) do
            -- make sure we dont select things that we aren't supposed to see, only target things we need
            if (target.type ~= "car" or target.name == "space-pod") and not target.prototype.hidden and proxy_targets[target.type][metadata[index .. "_inventory"]] then
                -- set new target and proper inventory target index
                entity.proxy_target_entity = target
                entity.proxy_target_inventory = proxy_targets[target.type][ metadata[index .. "_inventory"] --[[@as string]] ]
                target.teleport(0) -- set it on top so its the default target
                inserter[index] = entity
                break
            end
        end
    end
    if not metadata.drop_target and not metadata.pickup_target then
        storage.programmable_inserters[inserter.unit_number] = nil
        return -- clear data, its no longer required
    end
end

local function update_gui(entity, player_index)
    if not entity or (entity.type == "entity-ghost" and entity.ghost_type or entity.type) ~= "inserter" then return end
    if not valid(entity.unit_number) then return end
    local player = game.get_player(player_index) --[[@as LuaPlayer]]

    local tags = (entity.tags or {})["py-dynamic-inserter"]

    local metadata = storage.programmable_inserters[entity.unit_number] or {}
    local drop_target = metadata.drop_target and metadata.drop_target.proxy_target_entity or entity.drop_target
    local pickup_target = metadata.pickup_target and metadata.pickup_target.proxy_target_entity or entity.pickup_target

    local relative = player.gui.relative

    if not relative["programmable-inserter-gui"] then
        -- recreate main gui
        local window = player.gui.relative.add{
            type = "frame",
            name = "programmable-inserter-gui",
            style = "invisible_frame",
            anchor = {
                gui = defines.relative_gui_type.inserter_gui,
                position = defines.relative_gui_position.right,
            },
        }

        -- add 'settings' button
        local mini_window = window.add{
            type = "frame",
            name = "mini-frame",
        }
        mini_window.style.top_padding = 5
        mini_window.style.bottom_padding = 5
        mini_window.style.left_padding = 5
        mini_window.style.right_padding = 5
        mini_window.add{
            type = "sprite-button",
            name = "show-inserter-settings",
            style = "close_button",
            sprite = "utility/tip_icon",
            tooltip = {"tooltip.show-inserter-settings"},
        }

        -- add main settings window
        local main_frame = window.add{
            type = "frame",
            name = "main-frame",
            direction = "vertical",
        }
        main_frame.visible = false
        main_frame.add{
            type = "flow",
            name = "titlebar",
            direction = "horizontal",
        }.add{
            type = "label",
            style = "frame_title",
            caption = {"tooltip.inserter-settings-title"},
        }
        local header = main_frame.titlebar.add{
            type = "empty-widget",
            style = "draggable_space_header",
        }
        header.style.horizontally_stretchable = true
        header.style.natural_height = 24
        header.style.height = 24
        header.style.right_margin = 5
        main_frame.titlebar.add{
            type = "sprite-button",
            name = "hide-inserter-settings",
            style = "close_button",
            sprite = "utility/close",
        }

        main_frame = main_frame.add{
            type = "frame",
            name = "sub-frame",
            style = "inside_shallow_frame_with_padding_and_vertical_spacing",
            direction = "vertical",
        }

        -- update checkboxes
        local drop_target_type = drop_target and (drop_target.type ~= "entity-ghost" and drop_target.type or drop_target.ghost_type)
        main_frame.add{
            type = "drop-down",
            name = "drop_target",
            items = {
                {"",                                                                                                                 {"inventory-target.default"}},
                {drop_target_type and (proxy_targets[drop_target_type] or {}).cargo and "" or "tooltip.unavailable-insert-target",   {"inventory-target.cargo"}},
                {drop_target_type and (proxy_targets[drop_target_type] or {}).input and "" or "tooltip.unavailable-insert-target",   {"inventory-target.input"}},
                {drop_target_type and (proxy_targets[drop_target_type] or {}).fuel and "" or "tooltip.unavailable-insert-target",    {"inventory-target.fuel"}},
                {drop_target_type and (proxy_targets[drop_target_type] or {}).modules and "" or "tooltip.unavailable-insert-target", {"inventory-target.modules"}},
            },
            tooltip = {"tooltip.inserter-drop-target-tooltip"},
            selected_index = selection_indices.input[(tags or metadata).drop_target_inventory] or 1,
        }
        local pickup_target_type = pickup_target and (pickup_target.type ~= "entity-ghost" and pickup_target.type or pickup_target.ghost_type)
        main_frame.add{
            type = "drop-down",
            name = "pickup_target",
            items = {
                {"",                                                                                                                          {"inventory-target.default"}},
                {pickup_target_type and (proxy_targets[pickup_target_type] or {}).cargo and "" or "tooltip.unavailable-insert-target",        {"inventory-target.cargo"}},
                {pickup_target_type and (proxy_targets[pickup_target_type] or {}).output and "" or "tooltip.unavailable-insert-target",       {"inventory-target.output"}},
                {pickup_target_type and (proxy_targets[pickup_target_type] or {}).burnt_result and "" or "tooltip.unavailable-insert-target", {"inventory-target.burnt_result"}},
                {pickup_target_type and (proxy_targets[pickup_target_type] or {}).modules and "" or "tooltip.unavailable-insert-target",      {"inventory-target.modules"}},
                {pickup_target_type and (proxy_targets[pickup_target_type] or {}).trash and "" or "tooltip.unavailable-insert-target",        {"inventory-target.trash"}},
                {pickup_target_type and (proxy_targets[pickup_target_type] or {}).dump and "" or "tooltip.unavailable-insert-target",         {"inventory-target.dump"}},
            },
            tooltip = {"tooltip.inserter-pickup-target-tooltip"},
            selected_index = selection_indices.output[(tags or metadata).pickup_target_inventory] or 1,
        }
    else
        relative["programmable-inserter-gui"].visible = true
        local sub_frame = relative["programmable-inserter-gui"]["main-frame"]["sub-frame"]

        -- update checkboxes
        local drop_target_type = drop_target and (drop_target.type ~= "entity-ghost" and drop_target.type or drop_target.ghost_type)
        sub_frame.drop_target.items = {
            {"",                                                                                                                 {"inventory-target.default"}},
            {drop_target_type and (proxy_targets[drop_target_type] or {}).cargo and "" or "tooltip.unavailable-insert-target",   {"inventory-target.cargo"}},
            {drop_target_type and (proxy_targets[drop_target_type] or {}).input and "" or "tooltip.unavailable-insert-target",   {"inventory-target.input"}},
            {drop_target_type and (proxy_targets[drop_target_type] or {}).fuel and "" or "tooltip.unavailable-insert-target",    {"inventory-target.fuel"}},
            {drop_target_type and (proxy_targets[drop_target_type] or {}).modules and "" or "tooltip.unavailable-insert-target", {"inventory-target.modules"}},
        }
        sub_frame.drop_target.selected_index = selection_indices.input[(tags or metadata).drop_target_inventory] or 1
        local pickup_target_type = pickup_target and (pickup_target.type ~= "entity-ghost" and pickup_target.type or pickup_target.ghost_type)
        sub_frame.pickup_target.items = {
            {"",                                                                                                                          {"inventory-target.default"}},
            {pickup_target_type and (proxy_targets[pickup_target_type] or {}).cargo and "" or "tooltip.unavailable-insert-target",        {"inventory-target.cargo"}},
            {pickup_target_type and (proxy_targets[pickup_target_type] or {}).output and "" or "tooltip.unavailable-insert-target",       {"inventory-target.output"}},
            {pickup_target_type and (proxy_targets[pickup_target_type] or {}).burnt_result and "" or "tooltip.unavailable-insert-target", {"inventory-target.burnt_result"}},
            {pickup_target_type and (proxy_targets[pickup_target_type] or {}).modules and "" or "tooltip.unavailable-insert-target",      {"inventory-target.modules"}},
            {pickup_target_type and (proxy_targets[pickup_target_type] or {}).trash and "" or "tooltip.unavailable-insert-target",        {"inventory-target.trash"}},
            {pickup_target_type and (proxy_targets[pickup_target_type] or {}).dump and "" or "tooltip.unavailable-insert-target",         {"inventory-target.dump"}},
        }
        sub_frame.pickup_target.selected_index = selection_indices.output[(tags or metadata).pickup_target_inventory] or 1
    end
end

-- TODO fix upgrade events breaking it

py.on_event(py.events.on_gui_opened(), function(event)
    if game.get_player(event.player_index) --[[@cast -?]].opened_gui_type ~= defines.gui_type.entity then return end
    update_gui(event.entity, event.player_index)
end)

py.on_event(defines.events.on_gui_closed, function(event)
    if game.get_player(event.player_index) --[[@cast -?]].gui.relative["programmable-inserter-gui"] and
        game.get_player(event.player_index) --[[@cast -?]].gui.relative["programmable-inserter-gui"].visible
    then
        game.get_player(event.player_index) --[[@cast -?]].gui.relative["programmable-inserter-gui"].visible = false
    end
end)

py.on_event(defines.events.on_gui_selection_state_changed, function(event)
    local element = event.element
    local player = game.get_player(event.player_index) --[[@as LuaPlayer]]

    if not element or element.get_mod() ~= "pycoalprocessing" or element.type ~= "drop-down" or player.opened_gui_type ~= defines.gui_type.entity then return end

    local entity = player.opened ---@cast entity LuaEntity
    local selection = element.items[element.selected_index][2][1]:sub(18)

    if entity.type == "entity-ghost" then
        local tags = entity.tags or {}
        tags["py-dynamic-inserter"] = tags["py-dynamic-inserter"] or {}
        tags["py-dynamic-inserter"][element.name .. "_inventory"] = element.selected_index ~= 1 and selection or nil
        if not tags["py-dynamic-inserter"].drop_target_inventory and not tags["py-dynamic-inserter"] --[[@as table]].pickup_target_inventory then tags["py-dynamic-inserter"] = nil end
        entity.tags = tags
    else
        ---@cast entity.unit_number -?
        local metadata = storage.programmable_inserters[entity.unit_number] or {inserter = entity}
        -- "default" logic
        if element.selected_index == 1 then
            -- delete proxy container and remove it's reference
            metadata[element.name].destroy()
            metadata[element.name] = nil
            metadata[element.name .. "_inventory"] = nil
            -- set target entity
            entity[element.name] = nil
            -- remove from storage if neither exists
            if not metadata.drop_target and not metadata.pickup_target then
                storage.programmable_inserters[entity.unit_number] = nil
            end
        else
            -- save the target inventory
            metadata[element.name .. "_inventory"] = selection
            -- create proxy container if required
            metadata[element.name] = metadata[element.name] or entity.surface --[[@cast -?]].create_entity{
                name = "py-dynamic-inserter-target",
                force = entity.force,
                position = entity[element.name:sub(1, -7) .. "position"],
            } --[[@as LuaSurface.create_entity_param]]
            -- set target entity
            entity[element.name] = metadata[element.name]

            storage.programmable_inserters[entity.unit_number] = metadata
            update_targets(entity)
        end
    end

    update_gui(entity, event.player_index)
end)

py.on_event(py.events.on_gui_click(), function(event)
    local button = event.element
    if not button or not button.valid then return end
    if button.get_mod() ~= "pycoalprocessing" then return end

    if button.name == "show-inserter-settings" then
        local base = button.parent.parent
        button.parent.visible = false
        base["main-frame"].visible = true
    elseif button.name == "hide-inserter-settings" then
        local base = button.parent.parent.parent
        button.parent.parent.visible = false
        base["mini-frame"].visible = true
    end
end)

local search_range = script.active_mods.bobinserters and 4 or script.active_mods["quick-adjustable-inserters"] and 3 or 2

---@param event EventData.on_built_entity|EventData.on_robot_built_entity|EventData.on_space_platform_built_entity|EventData.script_raised_built|EventData.script_raised_revive
py.on_event(py.events.on_built(), function(event)
    if event.entity.type == "inserter" and event.tags and event.tags["py-dynamic-inserter"] then
        -- create relevant entities
        local metadata = event.tags["py-dynamic-inserter"] ---@cast metadata ProgrammableInserterData
        metadata.inserter = event.entity
        for index in pairs(metadata) do
            if index:sub(-9) == "inventory" then
                metadata[index:sub(1, -11)] = event.entity.surface.create_entity{
                    name = "py-dynamic-inserter-target",
                    force = event.entity.force,
                    position = event.entity[index:sub(1, -17) .. "position"], --[[@as MapPosition]]
                }
            end
        end
        -- save data to storage
        storage.programmable_inserters[ event.entity.unit_number --[[@as uint]] ] = metadata
        update_targets(event.entity)
    elseif (event.entity.type ~= "car" or event.entity.name == "space-pod") and proxy_targets[event.entity.type] then
        -- connect proxies to newly created entity
        local target = event.entity
        for _, inserter in pairs(target.surface.find_entities_filtered{
            area = {
                {
                    target.bounding_box.left_top.x - search_range,
                    target.bounding_box.left_top.y - search_range,
                },
                {
                    target.bounding_box.right_bottom.x + search_range,
                    target.bounding_box.right_bottom.y + search_range,
                },
            },
            type = "inserter",
        }) do
            update_targets(inserter)
        end
    end
end)

---@param event EventData.on_player_mined_entity|EventData.on_robot_mined_entity|EventData.on_space_platform_mined_entity|EventData.script_raised_destroy|EventData.on_entity_died
py.on_event(py.events.on_destroyed(), function(event)
    if event.entity.type ~= "inserter" or not storage.programmable_inserters[event.entity.unit_number] then return end

    for _, entity in pairs(storage.programmable_inserters[event.entity.unit_number]) do
        if entity.type == "proxy-container" and entity.valid then entity.destroy() end
    end
    storage.programmable_inserters[ event.entity.unit_number --[[@as uint]] ] = nil
end)

py.on_event(defines.events.on_player_rotated_entity, function(event)
    update_targets(event.entity)
end)

py.on_event(defines.events.on_entity_settings_pasted, function(event)
    local source = event.source
    local destination = event.destination
    local data -- store the data in an ambiguous table, save as tags or in storage depending on the destination
    -- both things must be inserters
    if (source.type == "entity-ghost" and source.ghost_type or source.type) ~= "inserter" or (destination.type == "entity-ghost" and destination.ghost_type or destination.type) ~= "inserter" then return end

    local metadata = storage.programmable_inserters[destination.unit_number]
    if source.type == "entity-ghost" then
        data = (source.tags or {})["py-dynamic-inserter"] or {}
    elseif storage.programmable_inserters[source.unit_number] then
        data = {
            drop_target_inventory = storage.programmable_inserters[source.unit_number].drop_target_inventory,
            pickup_target_inventory = storage.programmable_inserters[source.unit_number].pickup_target_inventory,
        }
    end

    if destination.type == "entity-ghost" then
        local tags = (destination.tags or {}) or {}
        tags["py-dynamic-inserter"] = data
        destination.tags = tags
    else
        if not data and storage.programmable_inserters[destination.unit_number] then
            -- remove old references
            if metadata.drop_target then metadata.drop_target.destroy() end
            if metadata.pickup_target then metadata.pickup_target.destroy() end
            storage.programmable_inserters[destination.unit_number] = nil
        elseif data and storage.programmable_inserters[destination.unit_number] then
            -- just update things
            metadata.drop_target_inventory = data.drop_target_inventory
            if not metadata.drop_target and metadata.drop_target_inventory then
                metadata.drop_target = destination.surface.create_entity{
                    name = "py-dynamic-inserter-target",
                    force = destination.force,
                    position = destination.drop_position,
                }
                destination.drop_target = metadata.drop_target
            elseif metadata.drop_target and not metadata.drop_target_inventory then
                metadata.drop_target.destroy()
                metadata.drop_target = nil
            end
            metadata.pickup_target_inventory = data.pickup_target_inventory
            if not metadata.pickup_target and metadata.pickup_target_inventory then
                metadata.pickup_target = destination.surface.create_entity{
                    name = "py-dynamic-inserter-target",
                    force = destination.force,
                    position = destination.pickup_position,
                }
                destination.pickup_target = metadata.pickup_target
            elseif metadata.pickup_target and not metadata.pickup_target_inventory then
                metadata.pickup_target.destroy()
                metadata.pickup_target = nil
            end
            update_targets(destination)
        elseif data then
            -- add all the things
            storage.programmable_inserters[destination.unit_number] = {
                inserter = destination,
                drop_target = data.drop_target_inventory and destination.surface.create_entity{
                    name = "py-dynamic-inserter-target",
                    force = destination.force,
                    position = destination.drop_position,
                } or nil,
                drop_target_inventory = data.drop_target_inventory,
                pickup_target = data.pickup_target_inventory and destination.surface.create_entity{
                    name = "py-dynamic-inserter-target",
                    force = destination.force,
                    position = destination.pickup_position,
                } or nil,
                pickup_target_inventory = data.pickup_target_inventory,
            }
            destination.drop_target = storage.programmable_inserters[destination.unit_number].drop_target
            destination.pickup_target = storage.programmable_inserters[destination.unit_number].pickup_target
            update_targets(destination)
        end
    end
end)

---@param event EventData.on_player_setup_blueprint
py.on_event(defines.events.on_player_setup_blueprint, function(event)
    local blueprint = game.get_player(event.player_index) --[[@cast -?]].blueprint_to_setup --[[@as LuaItemStack?]]
    -- if normally invalid
    if not blueprint or not blueprint.valid_for_read then blueprint = game.get_player(event.player_index) --[[@cast -?]].cursor_stack end
    -- if non existant, cancel
    if not blueprint then return end
    local entities = blueprint.get_blueprint_entities()
    if not entities then return end
    -- update entities
    local mapping ---@cast mapping table<uint32, LuaEntity> -- we might need it, might not
    for index, entity in pairs(entities) do
        -- add tags and remove proxy inventories as necessary
        if prototypes.entity[entity.name].type == "inserter" then
            mapping = mapping or event.mapping.get()
            if mapping[index] then
                if mapping[index].type == "entity-ghost" then
                    blueprint.set_blueprint_entity_tag(index, "py-dynamic-inserter", (mapping[index].tags or {})["py-dynamic-inserter"])
                elseif storage.programmable_inserters[mapping[index].unit_number] then
                    -- we only need to add data if data is in storage
                    blueprint.set_blueprint_entity_tag(index, "py-dynamic-inserter", {
                        drop_target_inventory = storage.programmable_inserters[ mapping[index].unit_number --[[@as uint]] ].drop_target_inventory,
                        pickup_target_inventory = storage.programmable_inserters[ mapping[index].unit_number --[[@as uint]] ].pickup_target_inventory,
                    })
                end
            end
        end
    end
end)

if script.active_mods["quick-adjustable-inserters"] then
    ---@diagnostic disable-next-line: undefined-field
    if defines.events.on_qai_inserter_vectors_changed then
        ---@diagnostic disable-next-line: undefined-field, type-not-found, param-type-mismatch
        ---@param event EventData.on_qai_inserter_vectors_changed
        script.on_event(defines.events.on_qai_inserter_vectors_changed, function(event)
            ---@diagnostic disable-next-line: undefined-field
            update_targets(event.inserter)
        end)
    end

    ---@diagnostic disable-next-line: undefined-field
    if defines.events.on_qai_inserter_adjustment_finished then
        ---@diagnostic disable-next-line: undefined-field, type-not-found, param-type-mismatch
        ---@param event EventData.on_qai_inserter_adjustment_finished
        script.on_event(defines.events.on_qai_inserter_adjustment_finished, function(event)
            ---@diagnostic disable-next-line: undefined-field
            update_targets(event.inserter)
        end)
    end
end

---@diagnostic disable-next-line: undefined-field
if script.active_mods["bobinserters"] and defines.events.on_bobs_inserter_adjusted then
    ---@diagnostic disable-next-line: undefined-field
    script.on_event(defines.events.on_bobs_inserter_adjusted, function(event)
        ---@diagnostic disable-next-line: undefined-field
        update_targets(event.entity)
    end)
end
