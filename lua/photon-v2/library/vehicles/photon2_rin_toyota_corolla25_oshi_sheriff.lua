if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2025 Toyota Corolla OCSO Auxiliary"
VEHICLE.Vehicle		= "25corollahb_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
    {
		Category = "Livery",
		Options = {
			{
				Option = "Parking Enforcement",
				SubMaterials = {
					{ Id = 21, Material = "rin/oshiumi_sheriff/corolla/parking" }
				},
			},
			{
				Option = "Auxiliary",
				SubMaterials = {
					{ Id = 21, Material = "rin/oshiumi_sheriff/corolla/auxiliary" }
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
						Component = "photon_standard_corollahb_sgm",
					}
				}
			}
		}
	},
	{
		Category = "Lightbar",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Component = "photon_sos_mpower_48_oshi_aux",
						Position = Vector( 0, -21, 69.2 ),
						Angles = Angle( -0.5, -90, 0 ),
						Scale = 0.87,
						BodyGroups = {
							["stealth"] = 1,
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
						Position = Vector( -13, 96, 25.7 ),
						Angles = Angle( 0, 99, 0 ),
						Scale = 1,
						States = { "A" },
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
								}
							},
							DVI = {
								Frames = {
									[0] = "[~A*0.5] 1",
									[1] = "1:~A",
								},
								Sequences = {
									["ON"] = sequence():Sequential(1, 0):Stretch(10),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									DVI = "ON"
								},
								["MODE3"] = {
									Light = "STAGE3"
								}
							},
						},
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 13, 96, 25.7 ),
						Angles = Angle( 0, 81, 0 ),
					},
				},
			},
		}
	},
	{
		Category = "Equipment",
		Options = {
			{
				Option = "Equipment",
				BodyGroups = {
					{ BodyGroup = "badge", Value = 1 },
					{ BodyGroup = "badge_trim", Value = 2 },
					{ BodyGroup = "rear_trim", Value = 1 },
					{ BodyGroup = "foglight_trim", Value = 1 },
					{ BodyGroup = "foglights", Value = 0 },
				},
				Properties = {
					Skin = 1,
				},
				SubMaterials = {
					{ Id = 25, Material = "sentry/25corollahb/rim2" }
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 15, 58.5 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 22, 33 ),
						Angles = Angle( 260, 270, 0 ),
						Scale = 0.34,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0.5, 17, 44 ),
						Angles = Angle( 70, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -40, 68 ),
						Angles = Angle( 0, 0, 2 ),
						Scale = 1,
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 98.7, 20.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 99.5, 20.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -102.7, 22.7 ),
						Angles = Angle( -6, -90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
				}
			}
		}
	},
}