-- boss's hudbar :



-- INTERVAL GLOBAL STEP 
local gs_update_interval = 1 -- a cada 2 segundos verificar
local gs_timer = 0

local hud_boss = nil 
local hud_boss_name = nil


local bosses_names = {


---- NSSM BOSSES
   {name = "nssm:giant_sandworm",tag = "Giant Sandworm Boss",bar_size = 330,bar_texture = "boss_bar_brown"},
   {name = "nssm:kraken",tag = "Kraken Boss" ,bar_size = 350,bar_texture = "boss_bar_pink"},
   {name = "nssm:echidna",tag = "Echidna Boss" ,bar_size = 240,bar_texture = "boss_bar_green"},
   {name = "nssm:phoenix",tag = "Phoenix Boss",bar_size = 160,bar_texture = "boss_bar_orange"},
   
   {name = "nssm:ant_queen",tag = "Ant Queen Boss" ,bar_size = 220,bar_texture = "boss_bar_brown"},
   {name = "nssm:lava_titan",tag = "Lava Titan Boss" ,bar_size = 240,bar_texture = "boss_bar_orange"},
   {name = "nssm:mese_dragon",tag = "Mese Dragon Boss",bar_size = 666,bar_texture = "boss_bar_yellow"},
   
   {name = "nssm:duckking",tag = "Duckking Boss" ,bar_size = 180,bar_texture = "boss_bar"},
   {name = "nssm:icelamander",tag = "Ice Lamander Boss" ,bar_size = 240,bar_texture = "boss_bar_blue"},
   {name = "nssm:pumpking",tag = "Mese Dragon Boss",bar_size = 220,bar_texture = "boss_bar_orange"},
   
---- DMOBS BOSSES
   {name = "dmobs:dragon_great",tag = "Boss Dragon",bar_size = 250,bar_texture = "boss_bar"},
   {name = "dmobs:waterdragon",tag = "Water Dragon Boss" ,bar_size = 127,bar_texture = "boss_bar_blue"},
   {name = "dmobs:wyvern",tag = "Wyvern Boss",bar_size = 150,bar_texture = "boss_bar_yellow"},
----LIVING NETHER BOSS
   {name = "livingnether:noodlemaster",tag = "Nood Lemaster",bar_size = 1000,bar_texture = "boss_bar"},
---- BALROG BOSS 
   {name = "mobs_balrog:balrog",tag = "Balrog",bar_size = 1000,bar_texture = "boss_bar_orange"},
   {name = "lottmobs:balrog",tag = "Balrog",bar_size = 1000,bar_texture = "boss_bar_orange"}, -- Lord of the test
---- ETHREAL BOSSES
   {name = "ethereal_bosses:crazymushroom",tag = "Crazy Mushroom Boss",bar_size = 1100,bar_texture = "boss_bar"},
   {name = "ethereal_bosses:frostyqueen",tag = "Frosty Queen Boss" ,bar_size = 1500,bar_texture = "boss_bar_blue"},
   {name = "ethereal_bosses:heated",tag = "Heated Boss",bar_size = 1300,bar_texture = "boss_bar_orange"},
--- FORGOTtEN MONSTERS
   {name = "forgotten_monsters:sking",tag = "Skull King Boss",bar_size = 700,bar_texture = "boss_bar_purple"},
   {name = "forgotten_monsters:golem",tag = "Golem Boss" ,bar_size = 500,bar_texture = "boss_bar_purple"},
   {name = "forgotten_monsters:meselord",tag = "Mese Lord Boss",bar_size = 300,bar_texture = "boss_bar_yellow"}
}


local function hudbar_bosses_update()
    local players = minetest.get_connected_players()
    
    for _, player in ipairs(players) do
        local pos = player:get_pos()
        
        for _, obj in pairs(minetest.get_objects_inside_radius(pos, 20)) do
            for _, boss in pairs(bosses_names) do
                local v_entity = obj:get_luaentity()
                
                if v_entity and v_entity.name == boss.name then
                    local health = v_entity.health
                    --- HUD 1
                    if hud_boss then
                        player:hud_change(hud_boss, "number", health)
                    else
                    	
                        local size_max = 1500 / health
                    	  
                        hud_boss = player:hud_add({
                            hud_elem_type = "statbar",
                            position = {x=0.3, y=0},
                            direction = 0,
                            offset = {x=50, y=50},
                            size = {x=size_max, y=30},    -- LIMITE DE AJUSTE PARA ATÉ 1500 DE SAUDE, PASSANDO ELA ESTENDE.. 
                            text = boss.bar_texture..".png",
                            number = health,
                            text2 = boss.bar_texture.."_bg.png",
                            item = boss.bar_size,
                            name = "boss_health" ,
                            max = 0,
                        })
                        
                        
                        
                    end
                    
                   
                    ----- HUD 2
                    if hud_boss_name then
                        player:hud_change(hud_boss_name, "text",boss.tag)
                    else
                        hud_boss_name = player:hud_add({
                            hud_elem_type = "text",
                            scale = {x=100, y=100},
                            text = boss.tag,
                            number = "0xFFFFFF",
                            --alignment  = {x=16,y=1},            
                            offset  = {x = 1000, y = 20},
                            size = {x=1.5, y=1.5},
                            style = 1 ,
                            name = "hud_boss_name",
                        })
                    end
                 
                    
                    --minetest.chat_send_all("teste ")
                    return
                end
            end
        end

        if hud_boss then
            player:hud_remove(hud_boss)
            hud_boss = nil
        end
        
        if hud_boss_name then
            player:hud_remove(hud_boss_name)
            hud_boss_name = nil
        end
    end
end

local gs_timer = 0
local gs_update_interval = 1 

minetest.register_globalstep(function(dtime)
    gs_timer = gs_timer + dtime
    
    if gs_timer >= gs_update_interval then
        -- Atualiza o HUD
        hudbar_bosses_update()
        
        gs_timer = 0
    end
end)

