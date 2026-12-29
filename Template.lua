include('organizer-lib')
include('ws_config')
include('crossbar')

WEAPON_PROFILES = {
    [0] = {
        -- name = "Naegling",
        -- type = "Sword",
        -- crossbar = "default",
    },
}

function get_sets()
    --------------------------------------
    -- Variables
    --------------------------------------
    gear_mode = gear_mode or 0
    weapon_mode = weapon_mode or 0

    switch_statustext(gear_mode, weapon_mode)

    --------------------------------------
    -- Precast sets
    --------------------------------------
    sets.precast = {}
    sets.precast.JA = {}
    --sets.precast.JA['ja'] = {}
    sets.precast.FC = {}

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------
    --WSD, PDL if ATK-Capped
    sets.precast.WSSingleHighATK = {}
    sets.precast.WSSingleLowATK = {}

    --PDL and Multi
    sets.precast.WSMultiHighATK = {}
    sets.precast.WSMultiLowATK = {}
    
    function update_ws_sets()
        if gear_mode == 0 then
            sets.precast.WSSingle = sets.precast.WSSingleLowATK
            sets.precast.WSMulti = sets.precast.WSMultiLowATK
        elseif gear_mode == 1 then
            sets.precast.WSSingle = sets.precast.WSSingleHighATK
            sets.precast.WSMulti = sets.precast.WSMultiHighATK
        end
 
        -----------Sword-----------
        --double    str50, mnd50        4,0     10,25   13,75
        sets.precast['Savage Blade'] = set_combine(sets.precast.WSSingle, {
            left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
            })
    end
    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast = {} 
    -- sets.midcast['Enfeebling Magic']  = {}
    -- sets.midcast['Enhancing Magic']  = {}
    -- sets.midcast['Elemental Magic'] = {}
    -- sets.midcast['Spellname'] = {}    
    -- sets.midcast.Spelltype = {}

    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------
    sets.aftercast = {}
    sets.aftercast.Idle = {}

    -- gear_mode

    --lowATK
    sets.aftercast.Idle[0]={}

    --highATK
    sets.aftercast.Idle[1]={}
        
    --other
    sets.aftercast.Idle[2]={}

    sets.aftercast.Movementspeed={
        -- body="Kupo Suit",            --ALL                                   18%
        -- ring="Shneddick Ring",       --ALL                                   18%
        -- feet="Hermes' Sandals",      --WAR                                   12%
        -- feet="Hermes' Sandals",      --MNK                                   12%
        -- feet="Herald's Gaiters",     --WHM other alternatives                12%
        -- feet="Herald's Gaiters",     --BLM other alternatives                12%
        -- legs="Carmine Cuisses +1",   --RDM                                   18%
        -- feet="Fajin Boots",          --THF                                   18%
        -- legs="Carmine Cuisses +1",   --PLD                                   18%
        -- legs="Carmine Cuisses +1",   --DRK                                   18%
        -- feet="Skadi's jambeaux",     --BST                                   12%
        -- feet="Fili Cothurnes +X",    --BRD                                   18%
        -- legs="Carmine Cuisses +1",   --RDM                                   18%
        -- legs="Carmine Cuisses +1",   --RNG other alternatives                18%
        -- feet="Danzo Sune-Ate",       --SAM                                   12%
        -- feet="Danzo Sune-Ate",       --NIN                                   12%
        -- legs="Carmine Cuisses +1",   --DRG                                   18%
        -- feet="Herald's Gaiters",     --SMN other alternatives                12%
        -- legs="Carmine Cuisses +1",   --BLU                                   18%
        -- legs="Carmine Cuisses +1",   --COR other alternatives                18%
        -- feet="Hermes' Sandals",      --PUP                                   12%
        -- feet="Tandava Crackows",     --PUP                                   12%
        -- feet="Herald's Gaiters",     --SCH other alternatives                12%
        -- feet="Geomancy sandals +X",  --GEO                                   18%
        -- legs="Carmine Cuisses +1",   --RUN                                   18%
    }

    sets.aftercast.Weapon = {}  
    
        -- weapon_mode 

    sets.aftercast.Weapon[0]={  --sword
        -- main="Naegling",
        -- sub="Blurred Shield +1"
        } 
 
    update_ws_sets()
end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------
function precast(spell)
    -- Job Ability-Boost
    if sets.precast.JA[spell.english] then
        equip(sets.precast.JA[spell.english])
    elseif sets.precast[spell.english] then
        equip(sets.precast[spell.english])
    elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
    -- Fast Cast for Magic    
    elseif spell.action_type == 'Magic' then
            equip(sets.precast.FC)
    end
end

function midcast(spell)    
    -- if string.find(spell.english,'Spelltype') then 
    --     equip(sets.midcast.Spelltype)
    -- elseif spell.english == 'Spellname' then
    --     equip(sets.midcast['Spellname'])
    -- elseif spell.skill == "Enfeebling Magic" then
    --     equip(sets.midcast['Enfeebling Magic'])
    -- elseif spell.skill == 'Enhancing Magic' then
    --     equip(sets.midcast['Enhancing Magic'])
    -- elseif spell.skill == 'Elemental Magic' then
    --     equip(sets.midcast['Elemental Magic'])
    -- end
end

function aftercast(spell)
    equip(set_combine(sets.aftercast.Idle[gear_mode],sets.aftercast.Weapon[weapon_mode]))	
    if player.status == "Idle" then
        equip(sets.aftercast.Movementspeed)
    end
	update_crossbar()
end

function status_change(new_status, old_status)
    if new_status == 'Idle' then
        equip(sets.aftercast.Movementspeed)
    elseif
        new_status == 'Engaged' then
        equip(sets.aftercast.Idle[gear_mode])
    end
end

-------------------------------------------------------------------------------------------------------------------
-- Stances
-------------------------------------------------------------------------------------------------------------------
function self_command(command)
    if command:lower() == 'switchgear' then gear_mode = (gear_mode+1)%1 end
    equip(sets.aftercast.Idle[gear_mode])

    if command:lower() == 'switchweapon' then weapon_mode = (weapon_mode+1)%2 end

    equip(sets.aftercast.Weapon[weapon_mode])
    switch_statustext(gear_mode,weapon_mode)
	update_crossbar()	    
    update_ws_sets()
end

function switch_statustext(gear_mode,weapon_mode)

    local gear_description = ({
        [0] = 'TP-LowATK',
        [1] = 'TP-HighATK',
        [2] = 'other'
    })[gear_mode] or 'Unknown'

    local profile = WEAPON_PROFILES[weapon_mode]
    local weapon_description = profile and profile.name or 'Unknown'

    send_command(
        'lua c JobHUD status "' ..
        gear_description .. '" "' ..
        weapon_description .. '"'
    )
end

function update_crossbar()

    switch_crossbar(weapon_mode)

end