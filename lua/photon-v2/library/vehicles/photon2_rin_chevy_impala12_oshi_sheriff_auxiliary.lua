if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2012 Chevrolet Impala OCSO Auxiliary"
VEHICLE.Vehicle		= "sm_chev_impalappv"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

VEHICLE.SubMaterials = {
	[0] = "sentry/13caprice/black",
	[2] = "sentry/13caprice/black",
	[3] = "sentry/shared/env_cubemap_model",
    [4] = "sentry/13caprice/black",
    [8] = "sentry/13caprice/int_chrome",
    [17] = "sentry/shared/glass",
    [20] = "sentry/13caprice/rim"
}

local sequence = Photon2.SequenceBuilder.New

local trimringx		= -1.4

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Auxiliary",
				SubMaterials = {
					{ Id = 19, Material = "rin/oshiumi_sheriff/impala/auxiliary" }
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 124.7, 22.9 ),
						Angles = Angle( 2, 90, 0 ),
						Scale = 0.98,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_aux",
						}
					}
				}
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
						Component = "photon_standard_2012impala",
						Segments = {
							["Headlight_flashers_ocso"] = {
								Frames = {
									[1] = "[~W2] HIGH_L",
									[2] = "[~W2] HIGH_R",
								},
								Sequences = {
									STAGE3 = sequence():Alternate(1,2,8),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = { 
									Headlight_flashers_ocso = "STAGE3",
								}
							},
						}
					}
				}
			}
		}
	},
	{
		Category = "Lightbar",
		Options = {
			{
				Option = "Soundoff nForce",
				Components = {
					{
						Component = "photon_code3_excalibur_oshi_auxiliary",
						Position = Vector( 0, -13, 75.6 ),
						Angles = Angle( 0, 180, 1.5 ),
						Scale = 1.02,
					},
				}
			}
		}
	},
	{
		Category = "Grille",
		Options = {
			{
				Option = "Whelen Ions",
				Components = {
					{
						Name = "@grille_ion",
						Component = "photon_whe_ion",
						Position = Vector( 11, 117.1, 33.3 ),
						Angles = Angle( -1, -8, 0 ),
						Scale = 0.9,
						States = { "A" },
						Segments = {
							LightOshi = {
								Frames = {
									[1] = "Light"
								},
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									LightOshi = "STAGE3"
								},
								["MODE3"] = {
									LightOshi = "STAGE3"
								}
							},
						}
					},
					{
						Inherit = "@grille_ion",
						Position = Vector( -11, 117.1, 33.3 ),
						Angles = Angle( 1, 8, 0 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									LightOshi = "STAGE3"
								},
								["MODE3"] = {
									LightOshi = "STAGE3"
								}
							},
						}
					},
                }
			},
		}
	},
	{
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				BodyGroups = {
					{ BodyGroup = "Trunk Trim", Value = 0 },
					{ BodyGroup = "Front Door Trim", Value = 1 },
					{ BodyGroup = "Rear Door Trim", Value = 1 }
				},
				Components = {
					{
						Component = "photon_fedsig_scsb",
						Position = Vector( 0, 12, 29 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					}
                },
				Props = {
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, 8, 4 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
                        RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 25, 65),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 20.9, 31.8 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.33,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30, 75.6 ),
						Angles = Angle( 0, 0, 2.5 ),
						Scale = 1,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -122.2, 32.5 ),
						Angles = Angle( -9, 270, 00 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
                    {
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 124, 23 ),
						Angles = Angle( 2, 90, 0 ),
						Scale = 1
					},
				}
			}
		}
	},
	{
		Category = "Wheels",
		Options = {
			{
				Option = "Steelies (Trim Rings)",
				Props = {
					{
						Name = "@wheels",
						Model = "models/anemolis/vehicle_wheels/anemolis_cvpi10_beautyrings.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						Bones = {
							["bone_wheel_front_left"] = {
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 180, 0 ),
								Follow = { Attachment = "wheel_fl" }
							},
							["bone_wheel_front_right"] = { 
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 180, 0 ),
								Follow = { Attachment = "wheel_fr" }
							},
							["bone_wheel_rear_left"] = { 
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 180, 0 ),
								Follow = { Attachment = "wheel_rl" }
							},
							["bone_wheel_rear_right"] = { 
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 180, 0 ),
								Follow = { Attachment = "wheel_rr" }
							}
						}
					}	
				},
			},
		}
	},
}