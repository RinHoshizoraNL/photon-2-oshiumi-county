if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2013 Ford Explorer OCSO Auxiliary"
VEHICLE.Vehicle		= "13fpiu_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

local trimringx		= 3

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Auxiliary",
				SubMaterials = {
					{ Id = 8, Material = "rin/oshiumi_sheriff/explorer13/auxiliary" }
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 121, 23.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.04,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_aux",
						},
					}
				}
			},
		}
	},
	{
		Category = "Standard Lighting",
		Options = {
			{
				Option = "Enabled",
				Components = {
					{
						Component = "photon_standard_sgmfpiu13",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[R] 6 7",
									[2] = "[W] 4 5",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
								}
							},
							Signal = {
								Sequences = {
									HAZARD_OSHI = sequence():Alternate( 1, 0, 8 ),
								}
							}
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = {
									WigWag = "WIGWAG"
								}
							},
							["Vehicle.Signal"] = {
								["HAZARD"] = {
									Signal = "HAZARD_OSHI"
								}
							},
						}
					}
				}
			},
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
						Position = Vector( 0, -13, 80.3 ),
						Angles = Angle( 0, 180, 1.5 ),
						Scale = 1.285,
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT13 = sequence():Alternate(2,0,8),
			                        SIGRIGHT13 = sequence():Alternate(3,0,8),
			                        HAZARD13 = sequence():Alternate(1,0,8),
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
									Signal = "SIGLEFT13",
								},
								["RIGHT"] = { 
									Signal = "SIGRIGHT13",
								},
								["HAZARD"] = { 
									Signal = "HAZARD13",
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
						Position = Vector( -15, 114, 29.3 ),
						Angles = Angle( 0, 98, 0 ),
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
						Position = Vector( 15, 114, 29.3 ),
						Angles = Angle( 0, 82, 0 ),
					},
				},
			}
		}
	},
	{
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				BodyGroups = {
					{ BodyGroup = "Badge_flex", Value = 1 },
					{ BodyGroup = "Grille", Value = 0 },
					{ BodyGroup = "Partition", Value = 1 },
				},
				SubMaterials = {
					{ Id = 7, Material = "photon/common/blank" }
				},
				Components = {
					{
						Component = "photon_sos_nergy",
						Position = Vector( 0, 7.7, 29.2 ),
						Angles = Angle( 32, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE
					}
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 29, 69.3 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( -0.2, 11.6, 31 ),
						Angles = Angle( 212, 270, 0 ),
						Scale = 0.35,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30.5, 81.15 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -123.7, 45 ),
						Angles = Angle( -8, 270, 00 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/schmal/sgm_fpiu13_glass.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, -90, 0 ),
						SubMaterials = {
							[2] = "rin/oshiumi_sheriff/explorer13/ocso_glass"
						}
					},
				}
			}
		}
	},
	{
		Category = "Wheels",
		Options = {
			{
				Option = "Steelies",
				BodyGroups = {
					{ BodyGroup = "hubcaps", Value = 0 },
				},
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
								Angles = Angle( 0, 0, 0 ),
								Follow = { Attachment = "wheel_fl" }
							},
							["bone_wheel_front_right"] = { 
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Follow = { Attachment = "wheel_fr" }
							},
							["bone_wheel_rear_left"] = { 
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Follow = { Attachment = "wheel_rl" }
							},
							["bone_wheel_rear_right"] = { 
								Position = Vector( trimringx, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Follow = { Attachment = "wheel_rr" }
							}
						}
					}	
				},
			},
		}
	},
}