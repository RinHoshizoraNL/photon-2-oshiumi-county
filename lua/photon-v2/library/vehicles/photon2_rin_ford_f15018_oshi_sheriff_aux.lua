if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2018 Ford F150 OCSO Auxiliary"
VEHICLE.Vehicle		= "sm18frdf150supercab"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Traffic",
				SubMaterials = {
					{ Id = 0, Material = "rin/oshiumi_sheriff/f150/traffic" }
				},
			},
		}
	},
	{
		Category = "Lighting",
		Options = {
			{
				Option = "Default",
				Components = {
					{
						Name = "@standard",
						Component = "photon_standard_smf15018_supercab",
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									["WIGWAG"] = "ALT",
								}
							}
						}
					},
				}
			}
		}
	},
	{
		Category = "Lightbar",
		Options = {
			{
				Option = "Code3 Excalibur",
				Components = {
					{
						Component = "photon_code3_excalibur_oshi_auxiliary",
						Position = Vector( 0, 13, 90.6 ),
						Angles = Angle( 0, 180, 2 ),
						Scale = 1.175,
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT18 = sequence():Alternate(2,0,10),
			                        SIGRIGHT18 = sequence():Alternate(3,0,10),
			                        HAZARD18 = sequence():Alternate(1,0,10),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									Rear = "FPIU1",
								},
								["MODE2"] = {
									Front = "FPIU2",
									Rear = "FPIU1",
								},
								["MODE3"] = {
									Front = "STAGE3",
									Rear = "STAGE3",
									Takedown = "STAGE3",
								}
							},
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									Signal = "SIGLEFT18",
								},
								["RIGHT"] = { 
									Signal = "SIGRIGHT18",
								},
								["HAZARD"] = { 
									Signal = "HAZARD18",
								},
							},
						},
					},
				}
			}
		}
	},
	{
		Category = "Grille Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@grille_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -14, 131, 44.26 ),
						Angles = Angle( 0, 98, 0.5 ),
						Scale = 1,
						States = { "A" },
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
									["SLOW"] = { 0,0,0,0,1,1,1,1 },
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Light = "SLOW"
								},
								["MODE3"] = {
									Light = "STAGE3"
								}
							},
						},
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 14, 131, 44.26 ),
						Angles = Angle( 0, 82, -0.5 ),
					},
				},
				Props = {
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -14, 131, 44.26 ),
						Angles = Angle( 0, 98, 0.5 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 14, 131, 44.26 ),
						Angles = Angle( 0, 82, -0.5 ),
						Scale = 1,
					},
				}
			}
		}
	},
	{
		Category = "Side Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@side_mpower",
						Component = "photon_sos_mpf3",
						Position = Vector( -25, 127.3, 44.7 ),
						Angles = Angle( 0, 145, 90 ),
						Scale = 1,
						States = { "A" },
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
									["SLOW"] = { 1,1,1,1,0,0,0,0 },
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Light = "SLOW"
								},
								["MODE3"] = {
									Light = "STAGE3"
								}
							},
						},
					},
					{
						Inherit = "@side_mpower",
						Position = Vector( 25, 127.3, 44.7 ),
						Angles = Angle( 0, 35, 90 ),
					},
				},
			}
		}
	},
    {
		Category = "Equipment",
		Options = {
			{
				Option = "Equipment",
				BodyGroups = {
					{ BodyGroup = "wheels", Value = 2 },
					{ BodyGroup = "grille", Value = 0 },
					{ BodyGroup = "front bumper", Value = 0 },
					{ BodyGroup = "rear bumper", Value = 0 },
					{ BodyGroup = "mirrors", Value = 0 },
					{ BodyGroup = "towbar", Value = 1 },
				},
				Components = {
					{
						Component = "photon_sos_nergy",
						Position = Vector( 0.5, 50.5, 67.8 ),
						Angles = Angle( 70, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE
					}
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 10, 46.7, 81 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -2, 91.8 ),
						Angles = Angle( 0, 0, -1 ),
						Scale = 1,
					},
					{
						Model = "models/anemolis/props/anemolis_f150toolbox.mdl",
						Position = Vector( 0, -40, 67.4 ),
						Angles = Angle( -0.5, -90, 0 ),
						Scale = 1
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -22, -55, 57.4 ),
						Angles = Angle( 0, 0, -0.5 ),
						Scale = 1
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -22, -55, 59.4 ),
						Angles = Angle( 0, 0, -0.5 ),
						Scale = 1
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -22, -55, 61.4 ),
						Angles = Angle( 0, 0, -0.5 ),
						Scale = 1
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -22, -55, 63.4 ),
						Angles = Angle( 0, 0, -0.5 ),
						Scale = 1
					},
					{
						Model = "models/props_c17/streetsign004f.mdl",
						Position = Vector( 15, -45, 42.8 ),
						Angles = Angle( 0, 20, 89.5 ),
						Scale = 1
					},
					{
						Model = "models/props_c17/signpole001.mdl",
						Position = Vector( -5, -35, 43.4 ),
						Angles = Angle( 0, 10, 89.5 ),
						Scale = Vector( 1, 1, 0.8 ),
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -131.2, 34 ),
						Angles = Angle( 0, 270, 00 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 134, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 134.7, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_aux",
						},
					},
				}
			}
		}
	},
}