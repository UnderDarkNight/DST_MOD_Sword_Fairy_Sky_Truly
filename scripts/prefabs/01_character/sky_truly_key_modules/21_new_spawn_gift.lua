--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--[[



]]--
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

return function(inst)
    if not TheWorld.ismastersim then
        return
    end
    inst:DoTaskInTime(1,function()
        if inst.components.sword_fairy_com_data:Get("new_spawn_gifts") then
            return
        end
        inst.components.sword_fairy_com_data:Set("new_spawn_gifts",true)

        for i = 1, 7, 1 do
            inst.components.inventory:GiveItem(SpawnPrefab("sword_fairy_food_white_spirit"))
            inst.components.inventory:GiveItem(SpawnPrefab("sword_fairy_food_fruit_liqor"))
            inst.components.inventory:GiveItem(SpawnPrefab("sword_fairy_food_tincture"))
            inst.components.inventory:GiveItem(SpawnPrefab("sword_fairy_food_sacred_wine"))
        end


    end)
end