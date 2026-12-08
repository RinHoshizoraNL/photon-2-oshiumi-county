if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2012 Chevrolet Impala OCSO"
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
				Option = "Patrol",
				SubMaterials = {
					{ Id = 19, Material = "rin/oshiumi_sheriff/impala/patrol" }
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 124.7, 22.9 ),
						Angles = Angle( 2, 90, 0 ),
						Scale = 0.98,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				}
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 19, Material = "rin/oshiumi_sheriff/impala/supervisor" }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					},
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
							["Rear_flashers_ocso"] = {
								Off = "OFF",
								Frames = {
									[1] = "10:~R 11:~R",
									[2] = "13:W 14:W",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 1, 2 ):SetTiming( 1/20 ),
								}
							}
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = { 
									Headlight_flashers_ocso = "STAGE3",
									Rear_flashers_ocso = "STAGE3"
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
				Option = "Federal Signal Vision SL",
				Components = {
					{
						Component = "lr_photon_fedsig_vision_oshi",
						Position = Vector( 0, -10, 74.2 ),
						Angles = Angle( 0, 180, 1 ),
						Scale = 1.05,
						BodyGroups = {
							["center_pod"] = 1,
							["inner_pod"] = 1,
							["middle_pod"] = 1,
							["outer_pod"] = 1,
							["decal"] = 1,
						},
						Bones = {
							["mount_l"] =	{ Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), 1 },
							["mount_r"] =	{ Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), 1 },
							["strap_l"] =	{ Vector( -0.5, 4.02, -1 ), Angle( 0, 0, -30 ), 1 },
							["strap_r"] =	{ Vector( -0.5, -4.02, -1 ), Angle( 0, 0, 30 ), 1 },
						},
						Segments = {
							SignalMaster = {
								Sequences = {
									SIGLEFT12 = sequence():Alternate(24,0,11),
			                        SIGRIGHT12 = sequence():Alternate(25,0,11),
			                        HAZARD12 = sequence():Alternate(26,0,11),
								}
							},
						},
						Inputs = {
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									SignalMaster = "SIGLEFT12",
								},
								["RIGHT"] = { 
									SignalMaster = "SIGRIGHT12",
								},
								["HAZARD"] = { 
									SignalMaster = "HAZARD12",
								},
							},
						},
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
						States = { "R" },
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
		Category = "Rear Deck Lights",
		Options = {
			{
				Option = "Federal Signal Cudas",
				Components = {
					{
						Component = "photon_fedsig_cuda_oshi",
						Position = Vector( -16, -82, 59  ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_cuda_oshi",
						Position = Vector( 16, -82, 59  ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			},
		}
	},
	{
		Category = "Siren",
		Options = {
			{
				Option = "Federal Signal Smart Siren",
				Components = {
					{
						Name = "@siren_speaker",
						Component = "siren_prototype",
						Model = "models/gandhi/props/es100.mdl",
						Position = Vector( 0, 107, 29.3 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						Siren = "fedsig_smartsiren",
						Templates = {
							["Sound"] = { 
								Tone = {
									DSP = 0,
									Pitch = 100
								}
							}
						},
						Inputs = { 
							["Emergency.SirenParkKill"] = { ["PARK"] = {} }
						}
					},
				}
			}
		}
	},
	{
		Category = "Spotlight",
		Options = {
			{
				Option = "Pillar Spotlight",
				Components = {
					{
						Component = "photon_par46_left",
						Position = Vector( -35.5, 35, 58 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[5] = "sentry/shared/env_cubemap_model"
						}
					},
				},
			},
		}
	},
	{
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 6.5, 20, 43 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 1,
						Options = {
							Pole = 2,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win7",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
                },
                BodyGroups = {
					{ BodyGroup = "Trunk Trim", Value = 0 },
					{ BodyGroup = "Front Door Trim", Value = 1 },
					{ BodyGroup = "Rear Door Trim", Value = 1 }
				},
				Props = {
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 9, 5 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
                        RenderGroup = RENDERGROUP_OPAQUE,
					},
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
						Model = "models/gandhi/props/vision.mdl",
						Position = Vector( 0, 12, 29 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 0.8,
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
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -5, -40, 75.1 ),
						Angles = Angle( -0.5, 0, 4.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 5, -40, 75.1 ),
						Angles = Angle( 0.5, 0, 4.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -104, 59.1 ),
						Angles = Angle( -3.7, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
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