include('organizer-lib')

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
    -- default set
    sets.precast.WS = {}        
    --sets.precast.WS['ws'] = set_combine(sets.precast.WS, {})

    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast = {}
    sets.midcast['Elemental Magic']  = {}
    -- sets.midcast['Enfeebling Magic']  = {}
    -- sets.midcast['Enhancing Magic']  = {}
    -- sets.midcast['Elemental Magic']  = {}
    sets.midcast.geoskill = {
        main="Solstice",
        range="Dunna",
        head="Azimuth Hood",
        body="Bagua Tunic",
        hands="Geo. Mitaines",
        neck="Bagua Charm +2",
        left_ear="Gna Earring",
        right_ear="Azimuth Earring",
        left_ring="Stikini Ring +1",
        right_ring="Stikini Ring",
        --back={ name="Lifestream Cape", augments={'Geomancy Skill +8','Indi. eff. dur. +15','Pet: Damage taken -3%',}},
        }
    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------
    sets.aftercast = {}
    sets.aftercast.Idle = {}
    sets.aftercast.Weapon = {}  
    
    -- gear_mode
    sets.aftercast.Idle[0]={ --refresh
        main="Solstice",
        sub="Sors Shield",
        range="Dunna",
        head="Azimuth Hood",
        body="Azimuth Coat +2",
        hands="Geo. Mitaines",
        legs="Mallquis Trews +1",
        feet="Bagua Sandals",
        neck="Bagua Charm +2",
        waist="Fucho-no-Obi",
        left_ear="Gna Earring",
        right_ear="Azimuth Earring",
        left_ring="Stikini Ring +1",
        right_ring="Murky Ring",
        back="Nexus Cape",
        }
    sets.aftercast.Idle[1]={ --Pet DT

        }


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
        feet="Geomancy sandals",      --GEO                                   18%
        -- legs="Carmine Cuisses +1",   --RUN                                   18%
    }

    -- weapon_mode        
    sets.aftercast.Weapon[0]={}       
    sets.aftercast.Weapon[1]={}    

end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------
function precast(spell)
    -- Job Ability-Boost
    if sets.precast[spell.english] then
        equip(sets.precast[spell.english])
    -- Fast Cast for Magic    
    elseif spell.action_type == 'Magic' then
            equip(sets.precast.FC)
    end
end

function midcast(spell) 
    -- Magic-Boost   
    if string.find(spell.english,'Geo-') or string.find(spell.english,'Indi-') then 
         equip(sets.midcast.geoskill)
    -- elseif spell.english == 'exact name' then
    --     equip(sets.midcast.magic)
    -- elseif spell.skill == 'Enfeebling Magic' then
    --     equip(sets.midcast['Enfeebling Magic'])
    -- elseif spell.skill == 'Enhancing Magic' then
    --     equip(sets.midcast['Enhancing Magic'])
    elseif spell.skill == 'Elemental Magic' then
         equip(sets.midcast['Elemental Magic'])
    -- elseif spell.skill then
    --     equip(sets.aftercast.Idle)
     end
end

function aftercast(spell)
    equip(set_combine(sets.aftercast.Idle[gear_mode],sets.aftercast.Weapon[weapon_mode]))	
    if player.status == "Idle" then
        equip(sets.aftercast.Movementspeed)
    end
	switch_crossbar(weapon_mode)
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

    if command:lower() == 'switchweapon' then weapon_mode = (weapon_mode+1)%1 end
    equip(sets.aftercast.Weapon[weapon_mode])
    switch_statustext(gear_mode,weapon_mode)
	switch_crossbar(weapon_mode)	    
end

function switch_statustext(gear_mode,weapon_mode)
    if gear_mode == 0 then
        gear_description = "refresh______"
    elseif gear_mode == 1 then
        gear_description = "DT/Burst_____"
    elseif gear_mode == 2 then
        gear_description = "Endamage_____"
    end
    if weapon_mode == 0 then
        weapon_description = "Club"
    elseif weapon_mode == 1 then
        weapon_description = "Dagger"
    elseif weapon_mode == 2 then
        weapon_description = "Endamage 0"
    elseif weapon_mode == 3 then
        weapon_description = "Endamage"
    end
    send_command('input //text status text Gear:'..gear_description..' Weapon:'..weapon_description)
end

function switch_crossbar(mode)
	if mode == 0 then
        -- send_command('input //xivcrossbar set job-default 2 6 ws "Savage Blade" t "Savage Blade"')
        -- send_command('input //xivcrossbar set job-default 2 7 ws "Requiescat" t "Requiescat"')
        -- send_command('input //xivcrossbar set job-default 2 8 ws "Spirits Within" t "Spirits Within"')
        -- send_command('input //xivcrossbar set job-default 2 5 ws "Sanguine Blade" t "Sanguine Blade"')
    end
    
    if mode == 1 then
        -- send_command('input //xivcrossbar set job-default 2 6 ws "Aeolian Edge" t "Aeolian Edge"')
    end


end