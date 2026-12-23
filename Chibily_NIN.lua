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
    sets.precast.Utsusemi = {    
        ammo="Impatiens",
        body="Mochi. Chainmail",
        neck="Magoraga Beads",
        left_ear="Loquac. Earring",
        left_ring="Kishar Ring",
    }
    sets.precast.FC = {}

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------
    -- default set
    --WSD, PDL if ATK-Capped
    sets.precast.WSSingle = {
        ammo="Coiste Bodhar",
        head="Hachiya Hatsuburi +4",
        body="Caligo Harness"
        -- body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs="Nyame Flanchard",  --wsd
        -- legs="Mpaca's Hose",     --pdl
        feet="Hattori kyahan +2",
        -- feet="Hattori kyahan +3",
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        right_ear="Hattori Earring",
        -- right_ear="Hattori Earring +2",
        left_ring="Gere Ring",
        right_ring="Rajas Ring",
        -- right_ring="Regal Ring",
        neck="Ninja Nodowa",
        -- neck="Ninja Nodowa +2",
        waist="Sailfi Belt +1",
        back={ name="Andartia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%',}},
}
    --PDL and Multi
    sets.precast.WSMulti = {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    }  
    --sets.precast.['ws'] = set_combine(sets.precast.WSSingle, {})
    sets.precast['Savage Blade'] = set_combine(sets.precast.WSSingle, {
        waist="Sailfi Belt +1",
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    })
    
    sets.precast['Blade: Shun'] = set_combine(sets.precast.WSSingle, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })
    sets.precast['Blade: Metsu'] = set_combine(sets.precast.WSSingle, {})
    sets.precast['Blade: Hi'] = set_combine(sets.precast.WSSingle, {
        ammo="Yetshila +1",
        -- body="Hattori Ningi +3",
        -- waist="Gerdr Belt",
        left_ear="Odr Earring",
        right_ear="Lugra Earring +1",
    })
    sets.precast['Blade: Ku'] = set_combine(sets.precast.WSSingle, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Lugra Earring",
        right_ear="Lugra Earring +1",
    })
    sets.precast['Blade: Ten'] = set_combine(sets.precast.WSSingle, {
        ammo="Seething Bomblet +1",
        neck="Rep. Plat. Medal",
        left_ear="Moonshade Earring",
        right_ear="Lugra Earring +1",
    })
    sets.precast['Blade: Chi'] = set_combine(sets.precast.WSSingle, {
        ammo="Seething Bomblet +1",
        -- head="Mochi. Hatsuburi +4",
        -- feet="Nyame Sollerets",
        neck="Fotia Gorget",
        waist="Fotia Belt",
        left_ear="Moonshade Earring",
        right_ear="Lugra Earring +1",
    })

    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast = {}
    -- sets.midcast['Enfeebling Magic']  = {}
    -- sets.midcast['Enhancing Magic']  = {}
    -- sets.midcast['Elemental Magic']  = {}
    -- sets.midcast.magic = {}
    sets.midcast.Utsusemi = {
        feet="Hattori Kyahan",
        back={ name="Andartia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
    }

    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------
    sets.aftercast = {}
    sets.aftercast.Idle = {}
    sets.aftercast.Weapon = {}  
    
    -- gear_mode
    sets.aftercast.Idle[0]={
        ammo="Seething Bomblet +1",
        head="Ken. Jinpachi +1",
        -- head="Malignance Chapeau",
        body="Ken. Samue +1",
        -- body="Mpaca's Doublet",
        hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
        legs="Mummu Kecks +2",
        feet="Ken. Sune-Ate +1",
        -- feet="Malignance boots",
        neck="Ninja Nodowa",
        -- neck="Ninja Nodowa +2",
        waist="Windbuffet Belt +1",
        left_ear="Cessance Earring",
        -- left_ear="Alabaster Earring",
        right_ear="Brutal Earring",
        left_ring="Gere Ring",
        right_ring="Lehko's ring",
        back={ name="Andartia's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
    }
    sets.aftercast.Idle[1]={}

    -- weapon_mode        
    sets.aftercast.Weapon[0]={
        main="Kikoku",
        sub="Raicho +1",
        }       
    sets.aftercast.Weapon[1]={
        main="Naegling",
        sub="Raicho +1",
    }    

end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------
function precast(spell)
    -- Job Ability-Boost
    if sets.precast[spell.english] then
        equip(sets.precast[spell.english])
    elseif string.find(spell.english,'Utsusemi') then 
        equip(sets.precast.Utsusemi)
    elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
    -- Fast Cast for Magic    
    elseif spell.action_type == 'Magic' then
            equip(sets.precast.FC)
    end
end

function midcast(spell) 
    -- Magic-Boost  
    if string.find(spell.english,'Utsusemi') then 
        equip(sets.midcast.Utsusemi)
    -- if string.find(spell.english,'part of the name') then 
    --     equip(sets.midcast.magic)
    -- elseif spell.english == 'exact name' then
    --     equip(sets.midcast.magic)
    -- elseif spell.skill == 'Enfeebling Magic' then
    --     equip(sets.midcast['Enfeebling Magic'])
    -- elseif spell.skill == 'Enhancing Magic' then
    --     equip(sets.midcast['Enhancing Magic'])
    -- elseif spell.skill == 'Elemental Magic' then
    --     equip(sets.midcast['Elemental Magic'])
    elseif spell.skill then
        equip(sets.aftercast.Idle)
    end
end

function aftercast(spell)
    equip(set_combine(sets.aftercast.Idle[gear_mode],sets.aftercast.Weapon[weapon_mode]))	
	switch_crossbar(weapon_mode)
end

function status_change(new_status, old_status)
    if new_status == 'Idle' then
        equip({feet="Danzo Sune-Ate"})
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
	switch_crossbar(weapon_mode)	
end

function switch_statustext(gear_mode,weapon_mode)
    if gear_mode == 0 then
        gear_description = "TP___________"
    elseif gear_mode == 1 then
        gear_description = "TP-HighATK___"
    end

    if weapon_mode == 0 then
        weapon_description = "Katana"
    elseif weapon_mode == 1 then
        weapon_description = "Sword"
    end
    send_command('input //text status text Gear:'..gear_description..' Weapon:'..weapon_description)
end

function switch_crossbar(mode)
    if mode == 0 then
        send_command('input //xivcrossbar set job-default 2 6 ws "Blade: Hi" t "Blade: Hi"')
        send_command('input //xivcrossbar set job-default 2 7 ws "Blade: Metsu" t "Blade: Metsu"')
        send_command('input //xivcrossbar set job-default 2 8 ws "Blade: Shun" t "Blade: Shun"')
        send_command('input //xivcrossbar set job-default 2 5 ws "Blade: Ku" t "Blade: Ku"')
    end
    if mode == 1 then
        send_command('input //xivcrossbar set job-default 2 6 ws "Savage Blade" t "Savage Blade"')
        send_command('input //xivcrossbar set job-default 2 7 ws "Flat Blade" t "Flat Blade"')
        send_command('input //xivcrossbar set job-default 2 8 ws "Circle Blade" t "Circle Blade"')
        send_command('input //xivcrossbar set job-default 2 5 ws "Sanguine Blade" t "Sanguine Blade"')
    end
end