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
    sets.precast = {}
    --sets.precast['ws or ja'] = {}
    sets.precast.PhantomRoll = {
        range={ name="Compensator", augments={'DMG:+15','AGI+15','Rng.Acc.+15',}},
        head={ name="Lanun Tricorne", augments={'Enhances "Winning Streak" effect',}},
        hands="Navarch's gants +1",
        left_ring="Luzaf's Ring",
        right_ring="Barataria Ring",        
        neck="Regal necklace",
        back={ name="Camulus's Mantle", augments={'"Dbl.Atk."+10',}},
    }
    sets.precast.Fold = {}  --hands="Lanun Gants +3"}
    sets.precast.FC = {}

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------
    --WSD, PDL if ATK-Capped
    sets.precast.WSSingle = {
        body="Raylesse Jerkin",
        -- body="Laksamana's Frac +4",
        hands="Meghanada Gloves",
        left_ring="Karieyh Ring", 
        back={name="Camulus's Mantle", augments={'Weapon skill damage +10%',}},
    }   
    --PDL and Multi
    sets.precast.WSMulti = {
        back={ name="Camulus's Mantle", augments={'Weapon skill damage +10%',}},
    }  
    --sets.precast.['ws'] = set_combine(sets.precast.WSSingle, {})
    sets.precast['Last Stand'] = set_combine(sets.precast.WSSingle,{})
    sets.precast['Savage Blade'] = set_combine(sets.precast.WSSingle, {})

    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast = {}
    -- sets.midcast['Enfeebling Magic']  = {}
    -- sets.midcast['Enhancing Magic']  = {}
    -- sets.midcast['Elemental Magic']  = {}
    -- sets.midcast.magic = {}

    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------
    sets.aftercast = {}
    sets.aftercast.Idle = {}
   
    sets.aftercast.Idle[0]={
        head="Mummu Bonnet +1",
        body="Meghanada Cuirie +2",
        hands="Mummu Wrists +1",
        legs="Meghanada Chausses +2",
        feet="Meghanada Jambeaux +1",
        neck="Commodore Charm",
        waist="Dynamic Belt",
        left_ear="Mache Earring",
        right_ear="Mache Earring",
        left_ring="Mummu Ring",
        right_ring="Murky Ring",
        back={ name="Camulus's Mantle", augments={'"Dbl.Atk."+10',}},
        }
    sets.aftercast.Idle[1]={}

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
        legs="Carmine Cuisses +1",   --COR other alternatives                18%
        -- feet="Hermes' Sandals",      --PUP                                   12%
        -- feet="Tandava Crackows",     --PUP                                   12%
        -- feet="Herald's Gaiters",     --SCH other alternatives                12%
        -- feet="Geo. Sandals +X",      --GEO                                   18%
        -- legs="Carmine Cuisses +1",   --RUN                                   18%
    }

    sets.aftercast.Weapon = {}  
    
    sets.aftercast.Weapon[0]={ 
        main="Naegling",
        range={ name="Compensator", augments={'DMG:+15','AGI+15','Rng.Acc.+15',}},
        ammo="Eminent Bullet",
        }
    sets.aftercast.Weapon[1]={
        main="Surcouf's Jambiya",
        range={ name="Compensator", augments={'DMG:+15','AGI+15','Rng.Acc.+15',}},
        ammo="Eminent Bullet",
        } 

end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------
function precast(spell)
    -- Job Ability-Boost
    if sets.precast[spell.english] then
        equip(sets.precast[spell.english])
    elseif (spell.type == 'CorsairRoll' or spell.english == "Double-Up") then 
            equip(sets.precast.PhantomRoll)
    elseif spell.english == 'Fold' and buffactive['Bust'] == 2 then 
        equip(sets.precast.Fold)       
    -- Fast Cast for Magic
    elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')    
    elseif spell.action_type == 'Magic' then
            equip(sets.precast.FC)
    end
end

function midcast(spell)  
    -- if string.find(spell.english,'part of the name') then 
    --     equip(sets.midcast.magictypename)
    -- elseif spell.english == 'exact name' then
    --     equip(sets.midcast.magicname)
    -- elseif spell.skill == 'Enfeebling Magic' then
    --     equip(sets.midcast['Enfeebling Magic'])
    -- elseif spell.skill == 'Enhancing Magic' then
    --     equip(sets.midcast['Enhancing Magic'])
    -- elseif spell.skill == 'Elemental Magic' then
    --     equip(sets.midcast['Elemental Magic'])
    -- elseif spell.skill then
    if spell.skill then
        equip(sets.aftercast.Idle)
    end
end

function buff_change(name, gain, buff_details)
    -- if name == '<buffname>'
    -- then
    --     if gain
    --     then
    --         weapon_mode = 1
    --         gear_mode = 1
    --     else 
    --         weapon_mode = 0
    --         gear_mode = 0
    --     end
    --     equip(set_combine(sets.aftercast.Idle[gear_mode],sets.aftercast.Weapon[weapon_mode]))	
    --     switch_crossbar(weapon_mode)
    -- end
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
    if command:lower() == 'switchgear' then gear_mode = (gear_mode+1)%2 end
    equip(sets.aftercast.Idle[gear_mode])

    if command:lower() == 'switchweapon' then weapon_mode = (weapon_mode+1)%2 end
    equip(sets.aftercast.Weapon[weapon_mode])
    switch_statustext(gear_mode,weapon_mode)
	switch_crossbar(weapon_mode)

    -- update_ws_sets()        
end

function switch_statustext(gear_mode,weapon_mode)

    local gear_description = ({
        [0] = 'TP-Build',
        [1] = 'DamageTaken'
    })[gear_mode] or 'Unknown'

    local weapon_description = ({
        [0] = 'Sword',
        [1] = 'Range'
    })[weapon_mode] or 'Unknown'

    send_command(
        'lua c JobHUD status "' ..
        gear_description .. '" "' ..
        weapon_description .. '"'
    )

end
function switch_crossbar(mode)

    if mode == 0 then
        send_command('input //xivcrossbar set job-default 2 6 ws "Savage Blade" t "Savage Blade"')
        send_command('input //xivcrossbar set job-default 2 7 ws "Split Shot" t "Split Shot"')
        send_command('input //xivcrossbar set job-default 2 8 ja "Light Shot" t "Light Shot"')
        send_command('input //xivcrossbar set job-default 2 5 ws "Hot Shot" t "Hot Shot"')
    end

	-- if mode == 1 or mode == 99 then
    --     send_command('input //xivcrossbar set job-default 2 6 ws "Catastrophe" t "Catastrophe"')
    --     send_command('input //xivcrossbar set job-default 2 7 ws "Cross Reaper" t "Cross Reaper"')
    --     send_command('input //xivcrossbar set job-default 2 8 ws "Entropy" t "Entropy"')
    --     send_command('input //xivcrossbar set job-default 2 5 ws "Insurgency" t "Insurgency"')
    -- end
end
