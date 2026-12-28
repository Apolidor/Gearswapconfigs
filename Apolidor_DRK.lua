include('organizer-lib')
include('ws_config')
include('crossbar')

WEAPON_PROFILES = {
    [0] = {
        name = "Torcleaver",
        type = "GreatSword",
        crossbar = "empy",
    },

    [1] = {
        name = "Apocalypse",
        type = "Scythe",
        crossbar = "relic",
    },

    [2] = {
        name = "Naegling",
        type = "Sword",
        crossbar = "default",
    },

    [3] = {
        name = "Club",
        type = "Club",
        crossbar = "default",
    },

    [4] = {
        name = "Hand2Hand",
        type = "Hand2Hand",
        crossbar = "default",
    },

    [5] = {
        name = "GreatAxe",
        type = "GreatAxe",
        crossbar = "default",
    },

    [99] = {
        name = "Souleater",
        type = "Scythe",
        crossbar = "default",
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
	sets.precast.JA['Arcane Circle'] = {feet="Ignominy Sollerets +4"}
    sets.precast.JA['Nether Void'] = {legs="Heath. Flanchard +2"}                                                       --legs="Heath. Flanchard +3"    sortie
    sets.precast.JA['Last Resort'] = {feet="Fallen's sollerets",back="Ankou's Mantle"}
    sets.precast.JA['Weapon Bash'] = {hands="Ig. Gauntlets +3"} 
    sets.precast.JA['Dark Seal'] = {head={ name="Fallen's Burgeonet +4", augments={'Enhances "Dark Seal" effect',}}}  
	sets.precast.JA['Blood Weapon'] = {body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}}}
    sets.precast.FC = {                                                                                                 --63% + 13%
        main="Shukuyu's Scythe",                                                                                        --13%
        ammo="Sapience Orb",                                                                                            --2%    
		head={ name="Carmine Mask", augments={'Accuracy+15','Mag. Acc.+10','"Fast Cast"+3',}},                          --12%
		--head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},                     --14%       abjuration  gil
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},                                  --10%
		hands="Leyline Gloves",                                                                                         --5%
		--hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}}, --8%        sinister reign
        legs="Enif cosciales",                                                                                          --8%
        feet="Carmine Greaves +1",                                                                                      --8%
        --feet="Odyssean Greaves",                                                                                      --11%       domain points
		--neck="Voltsurge Torque",                                                                                      --4%        HTNM
        right_ear="Malignance Earring",                                                                                 --4%
        left_ear="Loquac. Earring",                                                                                     --2%
        left_ring="Kishar Ring",                                                                                        --4%
        right_ring="Naji's Loop",                                                                                       --1%
        -- right_ring="Rahab Ring",                                                                                     --2%        Escha(AA TT)
        -- right_ring="Prolix Ring",                                                                                    --2%        Voidwatch
        back={ name="Ankou's Mantle", augments={'"Fast Cast"+10',}},                                                    --10%
    }
    sets.Impact = set_combine(sets.precast.FC, {head=empty,body={name="Twilight Cloak",mp=75}})  --body="Crepuscular cloak"

    --------------------------------------
    -- Weaponskill sets
    --------------------------------------
    --WSD, PDL if ATK-Capped
    sets.precast.WSSingleLowATK = {
        ammo="Knobkierrie",
        head="Nyame Helm",
        body="Ignominy Cuirass +4",
        -- body="Nyame Mail",
        hands="Nyame Gauntlets",
        legs={ name="Fall. Flanchard +4", augments={'Enhances "Muted Soul" effect',}},
        feet="Heathen's sollerets +3",
        neck={ name="Abyssal Beads +2", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear="Ishvara Earring",
        right_ear="Thrud Earring",
        -- right_ear=" Heathen's Earring +2",
        right_ring="Regal ring",
		--left_ring="Epaminondas's Ring",       aman    gil     nyzulevent
        left_ring="Niqmaddu Ring",
		--right_ring="Epaminondas's Ring",       aman    gil     nyzulevent
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
    } 
    sets.precast.WSSingleHighATK = {
        ammo="Knobkierrie",
        head="Heath. Bur. +3",
        body="Ignominy Cuirass +4",
        -- body="Nyame Mail",
        hands="Sakpata's Gauntlets",
        -- hands="Nyame Gauntlets",
        legs={ name="Fall. Flanchard +4", augments={'Enhances "Muted Soul" effect',}},
        -- legs="Nyame Flanchard",
        feet="Heath. Sollerets +3",
        neck={ name="Abyssal Beads +2", augments={'STR+19 "Store TP"+5 Physical Damage limit +7%',}},
        waist="Sailfi Belt +1",
        left_ear="Ishvara Earring",
        right_ear={ name="Heathen's Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+9','Mag. Acc.+9',}},
        -- right_ear="Heathen's Earring +2",
        left_ring="Niqmaddu Ring",
        -- left_ring="Epaminondas's Ring",
        right_ring="Ephramad's Ring",
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
    }
    --PDL and Multi
    sets.precast.WSMultiLowATK = {
        ammo="Coiste Bodhar",
        head="Sakpata's Helm",
        body="Ignominy Cuirass +4",
        -- body="Nyame Mail",
        hands="Fallen's Finger Gauntlets +4",
        -- hands="Sworn Gauntlets"
        legs="Ignominy Flanchard +3",
        -- legs="Nyame Flanchard",
        feet="Heathen's Sollerets +3",
        -- feet="Sworn Sabatons"
        neck={ name="Abyssal Beads +2", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        right_ear="Thrud Earring",
        left_ring="Niqmaddu Ring",
        right_ring="Ephramad's Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
    }
    sets.precast.WSMultiHighATK = {
        ammo="Coiste Bodhar",
        head="Heathen's Burgeonet +3",
        body="Sakpata's Plate",
        hands="Sakpata's Gauntlets",
        legs="Sakpata's Cuisses",
        feet="Sakpata's Leggings",
        -- feet="Sworn Sabatons"
        neck={ name="Abyssal Beads +2", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        right_ear="Heathen's Earring",
        -- right_ear="Heathen Earring +2",      sky/sea
        left_ring="Niqmaddu Ring",
        --left_ring="Sroda Ring",
        right_ring="Ephramad's Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
    }

    function update_ws_sets()
        if gear_mode == 0 then
            sets.precast.WSSingle = sets.precast.WSSingleLowATK
            sets.precast.WSMulti = sets.precast.WSMultiLowATK
        elseif gear_mode == 1 then
            sets.precast.WSSingle = sets.precast.WSSingleHighATK
            sets.precast.WSMulti = sets.precast.WSMultiHighATK
        end

    ---------Scythe------------
    --single    str40, int40    	2,75    2,75    2,75
    sets.precast['Catastrophe'] = set_combine(sets.precast.WSSingle, {})

    --double    str60, mnd60        2,0     4,0     7,0
    sets.precast['Cross Reaper'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    })

    --fourfold  int73               0,75    1,25    2,0     ftp-replicating
    sets.precast['Entropy'] = set_combine(sets.precast.WSMulti, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    --fourfold  str20, int20        0,5     3,25    6.0
    sets.precast['Insurgency'] = set_combine(sets.precast.WSMulti, {
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
    })

    --single    str60, mnd60        3,0     3,0     3,0
    sets.precast['Quietus'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    })

    --single    str100              1,0     1,0     1,0       
    sets.precast['Spinning Scythe'] = set_combine(sets.precast.WSSingle, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })

    -------Great Sword---------
    --single    str40, vit40        3,0     3,0     3,0
    sets.precast['Scourge'] = set_combine(sets.precast.WSSingle, {})

    --single    vit80               4,75    7,5     9,77
    sets.precast['Torcleaver'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        back={ name="Ankou's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%',}},
	})

    --fivefold  str73               0,72    1,5     2,25    ftp-replicating
    sets.precast['Resolution'] = set_combine(sets.precast.WSMulti, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
    })

    --single    str30, mnd30        1,0     1,0     1,0
    sets.precast['Shockwave'] = set_combine(sets.precast.WSSingle, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
    })     

    -----------Sword-----------
    --double    str50, mnd50        4,0     10,25   13,75
    sets.precast['Savage Blade'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    })

    --fivefold  mnd73               1,0     1,0     1,0     ftp-replicating
    sets.precast['Requiescat'] = set_combine(sets.precast.WSMulti, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
    })

    --single    str100              1,0     1,0     1,0
    sets.precast['Circle Blade'] = set_combine(sets.precast.WSSingle, {})
    
    --single    mnd50, str30        2,75    2,75    2,75
    sets.precast['Sanguine Blade'] = set_combine(sets.precast.WSSingle, {
        body="Fallen's Cuirass +3",
        hands="Fallen's Finger Gauntlets +4",
        neck="Sibyl scarf",
        waist="Fotia Belt",
        left_ear="Friomisi Earring",
        right_ear="Malignance Earring",
        right_ring="Metamorph Ring +1",
    })

    ------------Club-----------
    --single    str50, mnd50        3,5     8,75    12
    sets.precast['Judgment'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    })

    ----------Hand2Hand-----------
    --8hits    str15, vit15         1,25    1,25    1,25
    sets.precast['Asuran Fists'] = set_combine(sets.precast.WSMulti, {
        neck="Fotia Gorget",
        waist="Fotia Belt",
        back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
    })
    
    ----------Great Axe-----------
    --fourfold  vit73               1,0     3,5     6,5
    sets.precast['Upheaval'] = set_combine(sets.precast.WSMulti, {
        right_ring="Regal Ring",
        back={ name="Ankou's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%',}},
    })

    --single    str60               2,75    2,75    2,75
    sets.precast['Fell Cleave'] = set_combine(sets.precast.WSSingle, {})

    --single    str60, vit60        1,5     2,5     4,0
    sets.precast['Steel Cyclone'] = set_combine(sets.precast.WSSingle, {
        left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
        right_ring="Ephramad's Ring",
    })

    end
    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast = {} 
    -- sets.midcast['Enfeebling Magic']  = {       --nicht optimiert
	--     sub="Khonsu",
    --     ammo="Quartz Tathlum +1",
    --     head="Heathen's Burgeonet +3",
    --     body="Ignominy Cuirass +4",
    --     hands="Heathen's Gauntlets +2",
    --     legs="Heathen's Flanchard +2",
    --     feet="Heathen's Sollerets +3",
    --     neck="Null Loop",
    --     -- neck="Hoxne Torque",
    --     waist="Eschan Stone",
    --     left_ear={ name="Lugra Earring +1", augments={'Path: A',}},
    --     right_ear="Malignance Earring",
    --     left_ring="Kishar Ring",
    --     right_ring="Stikini Ring +1",
    --     back="Chuparrosa Mantle",
    --     }
    sets.midcast['Enfeebling Magic']  = {       --skill
	    sub="Khonsu",
	    -- sub="Mephitis Grip",
        ammo="Quartz Tathlum +1",
        head="Heathen's Burgeonet +3",
        -- head="Befouled Crown",
        body="Ignominy Cuirass +4",
        hands="Heathen's Gauntlets +2",
        -- hands="Avesta Bangles",
        legs="Heathen's Flanchard +2",
        feet="Heathen's Sollerets +3",
        -- feet="Veikr Pumps",
        neck="Incanter's torque",
        -- neck="Hoxne Torque",
        waist="Casso Sash",
        left_ear="Vor Earring",
        right_ear="Malignance Earring",
        -- right_ear="Enfeebling Earring",
        left_ring="Kishar Ring",
        right_ring="Stikini Ring +1",
        back="Chuparrosa Mantle",
        -- back="Altruistic Cape",
        }
    sets.midcast.Drain = {
        main="Misanthropy",
	    sub="Khonsu",
		range="Ullr", 
        -- head={ name="Fallen's Burgeonet +4", augments={'Enhances "Dark Seal" effect',}},
        -- body={ name="Valorous Mail", augments={'"Drain" and "Aspir" potency +5','CHR+1','Quadruple Attack +2','Accuracy+13 Attack+13',}},
        body="Lugra Cloak +1",                                                                              --Augmenten
        hands={ name="Fall. Fin. Gaunt. +4", augments={'Enhances "Diabolic Eye" effect',}},
		legs="Heathen's Flanchard +2",
		-- legs="Heathen's Flanchard +3",
        feet="Ratri Sollerets",
		-- feet="Ratri Sollerets +1",                                                                       --gil
        neck="Erra Pendant",
		waist="Austerity belt +1",
        left_ear="Mani Earring",
        -- right_ear="Hirudinea Earring",                                                                   --potency>skill?
        right_ear="	Abyssal Earring",
		-- right_ear="Malignance Earring",                                                                  --acc>skill?
        left_ring="Excelsis Ring",
        right_ring="Evanescence Ring",
        back={ name="Niht Mantle", augments={'Attack+10','Dark magic skill +8','"Drain" and "Aspir" potency +22',}}
        }
    sets.midcast.Endark = {
        head="Ig. Burgeonet +4",
        body="Demon's Harness",
		--body="Carmine Scale Mail +1",                                                                         abjuration  gil
        hands={ name="Fall. Fin. Gaunt. +4", augments={'Enhances "Diabolic Eye" effect',}},
		legs="Heathen's flanchard +2",
		-- legs="Heathen's flanchard +3",                                                                       sortie
        feet="Ratri Sollerets",
		--feet="Ratri Sollerets +1",                                                                            gil
        neck="Incanter's Torque",
        -- neck="Hoxne Torque",                                                                                 gil
        waist="Casso Sash",
        left_ear="Abyssal Earring",
        right_ear="Mani Earring",
        left_ring="Stikini Ring +1",
        right_ring="Evanescence Ring",
        back={ name="Niht Mantle", augments={'Attack+10','Dark magic skill +8','"Drain" and "Aspir" potency +22',}}
        --back={ name="Niht Mantle", augments={'Attack+10','Dark magic skill +10','"Drain" and "Aspir" potency +22',}}
        }
    sets.midcast['Elemental Magic'] = {   
        main="Naegling", 
        -- main="Pixquizpan +1",                                                                                    unm
	    sub="Khonsu",
        -- sub="Thrace strap",                                                                                   reisenjima
        ammo="Ghastly Tathlum +1",
        -- ammo="Ghastly Tathlum +1",                                                                           --augmented
        head="Nyame Helm",
        -- head="Sworn Crown",                                                                                   gil
        body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
        -- body="Sacro breastplate",                                                                             --HNM
        hands={ name="Fall. Fin. Gaunt. +4", augments={'Enhances "Diabolic Eye" effect',}},
        legs="Prestige brais",
        feet="Heathen's sollerets +3",
        neck="Sibyl Scarf",
        -- neck="Null Loop",
        waist="Eschan Stone",
        -- waist="Orpheus's Sash",                                                                               --gil
        left_ear="Friomisi Earring",
        -- left_ear="Crepuscular Earring",
        right_ear="Malignance Earring",
        left_ring="Stikini Ring +1",
        right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
        back="Murky Mantle",
        -- back={ name="Ankou's Mantle", augments={'INT+30 Magic Accuracy+20 Magic Damage+20 "Magic Atk. Bonus"+10',}}
        }
    sets.midcast.DreadSpikes = {
        main="Agwu's scythe",
	    sub="Utu grip",
        ammo="Egoist's Tathlum",
        head="Ratri Sallet",
		--head="Ratri Sallet +1",                                                                                   gil
        body="Heathen's Cuirass +2",
        body="Heathen's Cuirass +2",
        -- body="Heathen's Cuirass +3",                                                                             sortie
        hands="Ratri Gadlings",
		--hands="Ratri Gadlings +1",                                                                                gil
        legs="Ratri Cuisses",
    --legs="Ratri Cuisses +1",                                                                                      gil
        feet="Ratri Sollerets",
		--feet="Ratri Sollerets +1",                                                                                gil
        neck="Dualism collar +1",
        waist="Plat. Mog. Belt",
        left_ear="Odnowa Earring +1",
        -- left_ear="Odnowa Earring +1",                                                                            Lustreless Hide,
        right_ear="Alabaster earring",    
        left_ring="Meridian Ring",
        -- left_ring="Moonlight Ring",                                                                              gil
        right_ring="Bomb Queen Ring",
		--right_ring="Gelatinous Ring +1",                                                                          UNM
        back="Xucau Mantle",
        -- back="Moonlight Cape",                                                                                   gil
        }
    sets.midcast.Absorb = {   
        main="Shukuyu's Scythe",
        -- main="Liberator",
	    sub="Khonsu",
		range="Ullr",
        head="Ig. Burgeonet +4",
        body="Ignominy Cuirass +4",
		--body="Carmine Scale Mail +1",       abjuration  gil
        hands="Pavor Gauntlets",
        legs={ name="Fall. Flanchard +4", augments={'Enhances "Muted Soul" effect',}},
        -- legs="Heathen's Flanchard +3"
        feet="Ratri Sollerets",
        --feet="Ratri Sollerets +1",       gil
        neck="Erra Pendant",
        waist="Eschan Stone",
        -- waist="Null Belt",
        left_ear="Mani Earring",
        right_ear="Malignance Earring",
        -- right_ear="Heathen's Earring +2"
        left_ring="Kishar Ring",
        right_ring="Stikini Ring +1",
        back="Chuparrosa Mantle",
        }
    sets.midcast['Absorb-TP'] = set_combine(sets.midcast.Absorb, {
        hands="Heathen's gauntlets +3"
        })
    sets.midcast['Stun'] = {   
	    sub="Khonsu",
		range="Ullr",
        head="Ig. Burgeonet +4",
        body="Ignominy Cuirass +4",
        hands="Heathen's gauntlets +2",
        -- hands="Heathen's gauntlets +3",
        legs="Heathen's flanchard +2",
        -- legs="Heathen's flanchard +3",
        feet="Ignominy sollerets +4",
        neck="Null Loop",
        waist="Eschan Stone",
        left_ear="Malignance Earring",
        right_ear="Mani Earring",
        -- right_ear="Heathen's Earring +2"
        left_ring="Stikini Ring +1",
        right_ring="Stikini Ring +1",
        back={ name="Niht Mantle", augments={'Attack+10','Dark magic skill +8','"Drain" and "Aspir" potency +22',}}
        -- back={ name="Ankou's Mantle", augments={'INT+30 Magic Accuracy+20 Magic Damage+20 "Magic Atk. Bonus"+10',}}
        }    
    sets.midcast.Impact = {         --nicht optimiert
	    sub="Khonsu",
		range="Ullr",
        body="Twilight Cloak",
        hands={ name="Fall. Fin. Gaunt. +4", augments={'Enhances "Diabolic Eye" effect',}},
        legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',}},
        feet="Heathen's sollerets +3",
        neck="Erra Pendant",
        waist="Eschan Stone",
        left_ear="Abyssal Earring",
        right_ear="Mani Earring",
        left_ring="Stikini Ring +1",
        right_ring="Stikini Ring +1",
        back={ name="Niht Mantle", augments={'Attack+10','Dark magic skill +8','"Drain" and "Aspir" potency +22',}}
        }


    --------------------------------------
    -- Idle/resting/defense/etc sets
    --------------------------------------
    sets.aftercast = {}
    sets.aftercast.Idle = {}

    -- gear_mode    
    sets.aftercast.Idle[0]={    --lowATK 
        ammo="Coiste Bodhar",
        head="Hjarrandi helm",
        body="Sakpata's breastplate",
        hands="Sakpata's Gauntlets",
        legs="Sakpata's Cuisses",
        feet="Sakpata's Leggings",
        neck=" Null Loop",
        waist="Ioskeha Belt +1",
        left_ear="Brutal Earring",
        right_ear="Cessance Earring",
        left_ring="Niqmaddu Ring",
        right_ring="Petrov Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
        }

    sets.aftercast.Idle[1]={    --highATK
        ammo="Coiste Bodhar",
        head="Sakpata's Helm",
        -- head="Sworn Crown",
        body="Heathen's Cuirass +2",
        -- body="Sworn Platemail",
        hands="Heathen's Gauntlets +2",
        -- hands="Sworn Gauntlets",
        legs="Heathen's Flanchard +2",
        -- legs="Sworn Brais",
        feet="Sakpata's Leggings",
        -- feet="Sworn Sabatons",
        neck=" Null Loop",
        waist="Ioskeha Belt +1",
        -- waist="Windbuffet Belt +1",
        left_ear="Cessance Earring",
        -- left_ear="Schere Earring",
        right_ear="Brutal Earring",
        left_ring="Niqmaddu Ring",
        right_ring="Petrov Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
        }
        
    sets.aftercast.Idle[2]={    --normal
        ammo="Coiste Bodhar",
        head="Flam. Zucchetto +2",
        --body={ name="Valorous Mail", augments={'"Drain" and "Aspir" potency +5','CHR+1','Quadruple Attack +2','Accuracy+13 Attack+13',}},
        body="Sakpata's Plate", 
        hands="Sakpata's Gauntlets",
        legs="Ig. Flanchard +3",
        feet="Flam. Gambieras +2",
        neck={ name="Abyssal Beads +2", augments={'Path: A',}},
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        left_ear="Cessance Earring",
        right_ear="Brutal Earring",
        right_ring="Petrov Ring",
        left_ring="Niqmaddu Ring",
        back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
        }

    sets.aftercast.Idle[3]={    --subtle blow
        ammo="Coiste Bodhar",
        head="Sakpata's Helm",
        neck={"Bathy choker +1"},                                   --11
        --left_ear="Dignitary's earring",                           --5         reisenjima
        --right_ear="Schere Earring",                               --3
        left_ear="Cessance Earring",
        right_ear="Brutal Earring",
        body="Flamma Korazin +2",                                   --17
        --body="Dagon breastplate",                             --(2) 10        omen kin
        --body="Sulevia's Plate. +2", DT                            --5
        hands="Sakpata's Gauntlets",                                --8  
        left_ring="Niqmaddu Ring",                             --(2) 5
        right_ring="Chirich Ring +1",                                --10
        --back={ name="Ankou's Mantle", augments={'???,}},          --??
        waist={ name="Sailfi Belt +1", augments={'Path: A',}},
        --waist="Peiste Belt +1,                                    --10
        legs="Sakpata's Cuisses",  
        --legs="Sulev. Cuisses +2",                                 --5
        feet="Sakpata's Leggings",
        --feet="Sulev. Leggings +2",                                --5
        }

    sets.aftercast.Idle[99]={
        head="Twilight Helm",
        body="Crepuscular Mail",
    }

    sets.aftercast.Movementspeed={legs="Carmine Cuisses +1"}

    sets.aftercast.Weapon = {}  
    
        -- weapon_mode 
    sets.aftercast.Weapon[0]={  --gs
        main="Caladbolg",
        sub="Utu Grip"
        }    

    sets.aftercast.Weapon[1]={  --scythe
        main="Apocalypse",
        sub="Utu Grip"
        }     
    
    sets.aftercast.Weapon[2]={  --sword
        main="Naegling",
        sub="Blurred Shield +1"
        }
    
    sets.aftercast.Weapon[3]={  --Club
        main="Loxotic Mace +1",
        sub="Blurred Shield +1"
        }
    
    sets.aftercast.Weapon[4]={  --h2h
        main="Karambit",
        }
    
    sets.aftercast.Weapon[5]={  --ga
        main="Beheader",
        -- main="Lycurgos"              ambuscade   pulse
        sub="Utu Grip"
        }

    sets.aftercast.Weapon[99]={  --Soul Eater
        main="Agwu's Scythe",
        sub="Utu Grip",
        head="Ig. Burgeonet +3",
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
    elseif spell.english == 'Impact' then
        equip(sets.Impact)
    elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
    -- Fast Cast for Magic    
    elseif spell.action_type == 'Magic' then
            equip(sets.precast.FC)
    end
end

function midcast(spell)    
    if string.find(spell.english,'Absorb') then 
        if spell.english == 'Absorb-TP' then
            equip(sets.midcast['Absorb-TP'])
        else
            equip(sets.midcast.Absorb)
        end
    elseif spell.english == 'Impact' then
        equip(sets.midcast.Impact)
    elseif spell.english == 'Dread Spikes' then
        equip(sets.midcast.DreadSpikes)
    elseif string.find(spell.english,'Drain') then
        equip(sets.midcast.Drain)
    elseif string.find(spell.english,'Endark') then
        equip(sets.midcast.Endark)
    elseif spell.skill == 'Elemental Magic' then
        equip(sets.midcast['Elemental Magic'])
    elseif spell.skill == "Enfeebling Magic" then
        equip(sets.midcast['Enfeebling Magic'])
    elseif spell.skill then
        equip(sets.aftercast.Idle)
    end
end

function buff_change(name, gain, buff_details)
    -- send_command('input /p buff change')
    if name == 'Souleater'
    then
        if gain
        then
            weapon_mode = 99
        else 
            weapon_mode = 0
        end
        equip(set_combine(sets.aftercast.Idle[gear_mode],sets.aftercast.Weapon[weapon_mode]))	
        update_crossbar()
    -- elseif name == 'Sleep' 
    -- then
    -- send_command('input /p sleep')
    --     if gain        
    --     then
    --     send_command('input /p gain')
    --         equip({main="Helheim"})
    --         send_command('input /p prime')
    --     end
    -- else
    --     send_command('input /p '..name) 
    end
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
    if command:lower() == 'switchgear' then gear_mode = (gear_mode+1)%2 end
    equip(sets.aftercast.Idle[gear_mode])

    if command:lower() == 'switchweapon' then weapon_mode = (weapon_mode+1)%6 end

    equip(sets.aftercast.Weapon[weapon_mode])
    switch_statustext(gear_mode,weapon_mode)
	update_crossbar()	    
    update_ws_sets()
end

function switch_statustext(gear_mode,weapon_mode)

    local gear_description = ({
        [0] = 'TP-LowATK',
        [1] = 'TP-HighATK',
        [2] = 'TP-Build',
        [3] = 'SubtleBlow'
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