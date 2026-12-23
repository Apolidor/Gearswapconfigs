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
    sets.precast.WSSingle = {
        ammo="Knobkierrie",
        head={ name="Stinger Helm +1", augments={'Path: A',}},
        body="Ignominy Cuirass +3",
        hands="Sakpata's Gauntlets",
        legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
        feet="Sulev. Leggings +2",
        neck={ name="Abyssal Beads +1", augments={'Path: A',}},
        --neck={ name="Abyssal Beads +2", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear="Thrud Earring",
        right_ear="Ishvara Earring",
        left_ring="Karieyh Ring",
		--left_ring="Epaminondas's Ring",
        right_ring="Niqmaddu Ring",
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},}
    --PDL and Multi
    sets.precast.WSMulti = {
        ammo="Coiste Bodhar",
        head="Sakpata's Helm",
        body="Sakpata's Plate",
        hands="Sakpata's Gauntlets",
        legs="Sakpata's Cuisses",
        feet="Sakpata's Leggings",
        neck={ name="Abyssal Beads +1", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
        right_ring="Niqmaddu Ring",
        left_ring="Regal Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},}
    
    sets.precast['Savage Blade'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        })
  
    sets.precast['Upheaval'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        })
    
    --sets.precast.WS['ws'] = set_combine(sets.precast.WS, {})

    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast = {}
    -- sets.midcast['Enfeebling Magic']  = {}
    -- sets.midcast['Enhancing Magic']  = {}
    -- sets.midcast['Elemental Magic']  = {}
    --sets.midcast.magic = {}

    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------
    sets.aftercast = {}
    sets.aftercast.Idle = {}
    sets.aftercast.Idle[0]={    --normal
        ammo="Coiste Bodhar",
        head="Sakpata's Helm",
        body="Sakpata's Plate",
        hands="Sakpata's Gauntlets",
        legs="Sakpata's Cuisses",
        feet="Sakpata's Leggings",
        neck={ name="Abyssal Beads +1", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear="Ethereal Earring",
        right_ear="Brutal Earring",
        right_ring="Defending Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
        }
    sets.aftercast.Idle[1]={}

    -- weapon_mode 
    sets.aftercast.Weapon = {}       
    sets.aftercast.Weapon[0]={  --gs
    main="Devivifier",
    sub="Utu Grip"
    }        

    sets.aftercast.Weapon[1]={  --sword
    main="Naegling",
    sub="Blurred Shield" 
    }  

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
    -- elseif spell.skill then
    --     equip(sets.aftercast.Idle)
    -- end
end

function aftercast(spell)
    equip(set_combine(sets.aftercast.Idle[gear_mode],sets.aftercast.Weapon[weapon_mode]))	
	switch_crossbar(weapon_mode)
end

-------------------------------------------------------------------------------------------------------------------
-- Stances
-------------------------------------------------------------------------------------------------------------------
function self_command(command)
    if command:lower() == 'switchgear' then gear_mode = (gear_mode+1)%2 end
    equip(sets.aftercast.Idle[gear_mode])

    if command:lower() == 'switchweapon' then weapon_mode = (weapon_mode+1)%2 end

    equip(sets.aftercast.Weapon[weapon_mode])
    -- switch_statustext(gear_mode,weapon_mode)
	switch_crossbar(weapon_mode)	 
end

function switch_crossbar(mode)
    if mode == 0 then
        send_command('input /p ga')
        send_command('input //xivcrossbar set job-default 2 6 ws "Upheaval" t "Upheaval"')
        send_command('input //xivcrossbar set job-default 2 7 ws "Ukko\'s Fury" t "Ukko s Fury"')
        send_command('input //xivcrossbar set job-default 2 8 ws "Fell Cleave" t "Fell Cleave"')
        send_command('input //xivcrossbar set job-default 2 5 ws "Steel Cyclone" t "Steel Cyclone"')
    end

    if mode == 1 then
        send_command('input /p GS')
        send_command('input //xivcrossbar set job-default 2 6 ws "Scourge" t "Scourge"')
        send_command('input //xivcrossbar set job-default 2 7 ws "Resolution" t "Resolution"')
        send_command('input //xivcrossbar set job-default 2 8 ws "Shockwave" t "Shockwave"')
        send_command('input //xivcrossbar set job-default 2 5 ws "Herculean Slash" t "Herculean Slash"')
    end
end