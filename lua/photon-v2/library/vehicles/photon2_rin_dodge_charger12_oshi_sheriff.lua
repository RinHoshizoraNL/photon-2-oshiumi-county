if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2012 Dodge Charger OCSO"
VEHICLE.Vehicle		= "12charger_fm7_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

local WHEEL_X		= -1

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				SubMaterials = {
					{ Id = 23, Material = "rin/oshiumi_sheriff/charger12/patrol" }
				},
				Props = {
				    {
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 123, 20.4 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.97,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				},
			},
			{
				Option = "Highway Patrol",
				SubMaterials = {
					{ Id = 23, Material = "rin/oshiumi_sheriff/charger12/highway" }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_chase",
						}
					},
					{
						Model = "models/gandhi/props/nypd.mdl",
						Position = Vector( 0, 121, 24),
						Angles = Angle( 0, 270, 0 ),
						Scale = Vector( 1, 1.1, 1.2),
						Color = Color(0, 0, 0),
					},
				}
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 23, Material = "rin/oshiumi_sheriff/charger12/supervisor" }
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
			{
				Option = "Command",
				SubMaterials = {
					{ Id = 23, Material = "rin/oshiumi_sheriff/charger12/command" }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit_white",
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
						Component = "lr_photon_standard_charger12",
						Segments = {
							["Headlight_flashers"] = {
								Frames = {
									[1] = "3",
									[2] = "4",
								},
								Sequences = {
									STAGE3 = sequence():Alternate(1,2,8),
								}
							},
							["Fog_flashers_OCSO"] = {
								Frames = {
									[1] = "[SW] 5",
									[2] = "[SW] 6"
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 1, 2 ):SetTiming( 1/30 ),
								}
							},
							["Rear_flashers_OCSO"] = {
								Frames = {
									[1] = "9 10 15:W 16:W",
									[2] = "11"
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = { 
									Headlight_flashers = "STAGE3",
									Fog_flashers_OCSO = "STAGE3",
									Rear_flashers_OCSO = "STAGE3",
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
						Position = Vector( 0, -10, 71.3 ),
						Angles = Angle( 0, 180, 0 ),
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
							["strap_l"] =	{ Vector( 0, 4, -0.3 ), Angle( 1, -2, -30 ), 1 },
							["strap_r"] =	{ Vector( 0, -4, -0.3 ), Angle( 1, -2, 30 ), 1 },
						},
						Segments = {
							SignalMaster = {
								Sequences = {
									SIGLEFT12 = sequence():Alternate(24,0,10),
			                        SIGRIGHT12 = sequence():Alternate(25,0,10),
			                        HAZARD12 = sequence():Alternate(26,0,10),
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
		Category = "Grille Lights",
		Options = {
			{
				Option = "Whelen Ion",
				Components = {
					{
						Name = "@grille_ion",
						Component = "photon_whe_ion_surface",
						Position = Vector( 10, 117, 35.8  ),
						Angles = Angle( 182, -11, 0 ),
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
						Position = Vector( -10, 117, 35.8  ),
						Angles = Angle( 178, 11, 0 ),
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
						Position = Vector( -15, -77, 57.9  ),
						Angles = Angle( 0, 180, 3.5 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_cuda_oshi",
						Position = Vector( 15, -77, 57.9  ),
						Angles = Angle( 0, 180, -3.5 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			},
		}
	},
	{
		Category = "Spotlight",
		Options = {
			{
				Option = "Pillar Spotlights",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -34.5, 32, 58 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[7] = "sentry/shared/env_cubemap_model"
						}
					},
				},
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
						Position = Vector( 10, 111, 25 ),
						Angles = Angle( 0, 79, 0 ),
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
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				BodyGroups = {
					{ BodyGroup = "spotlight_l", Value = 1 },
					{ BodyGroup = "spotlight_r", Value = 1 },
					{ BodyGroup = "lightbar", Value = 0 },
					{ BodyGroup = "vertex", Value = 1 },
					{ BodyGroup = "interiorlights", Value = 1 },
					{ BodyGroup = "pushbar", Value = 1 },
					{ BodyGroup = "dodgebanner", Value = 1 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 6.5, 16, 45 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 0.9,
						Options = {
							Pole = 0,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win7",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 24.5, 64 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
                    {
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 7.9, 33 ),
						Angles = Angle( 180, 270, 0 ),
						Scale = 0.33,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 5, 4.5 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30, 73.1 ),
						Angles = Angle( 0, 0, 3.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -5, -40, 72.1 ),
						Angles = Angle( -1.5, 0, 6.7 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 5, -40, 72.1 ),
						Angles = Angle( 1.5, 0, 6.7 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -104, 55.8 ),
						Angles = Angle( -4.5, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -121.4, 29.4 ),
						Angles = Angle( -6, -90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 122.2, 20.4 ),
						Angles = Angle( 0, 90, 0 ),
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
				Option = "Hub Caps",
				Bones = {
					{ Bone = "fl_wheel", Scale = 0, Position = Vector(0, 0, 0), Angles = Angle(0, 0, 0) },
					{ Bone = "fr_wheel", Scale = 0, Position = Vector(0, 0, 0), Angles = Angle(0, 0, 0) },
					{ Bone = "bl_wheel", Scale = 0, Position = Vector(0, 0, 0), Angles = Angle(0, 0, 0) },
					{ Bone = "br_wheel", Scale = 0, Position = Vector(0, 0, 0), Angles = Angle(0, 0, 0) },
				},
				Props = {
					{
						Model = "models/lilranbay/vehicle_wheels/charger12_wheels.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						BodyGroups = {
							["wheels"] = 2,
						},
						Bones = {
							["bone_wheel_front_left"] = { 
								Position = Vector( -2.5, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Scale = 1,
								Follow = { Attachment = "wheel_fl" }
							},
							["bone_wheel_front_right"] = { 
								Position = Vector( -2.5, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Scale = 1,
								Follow = { Attachment = "wheel_fr" }
							},
							["bone_wheel_rear_left"] = { 
								Position = Vector( -2.5, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Scale = 1,
								Follow = { Attachment = "wheel_rl" }
							},
							["bone_wheel_rear_right"] = { 
								Position = Vector( -2.5, 0, 0 ),
								Angles = Angle( 0, 0, 0 ),
								Scale = 1,
								Follow = { Attachment = "wheel_rr" }
							}
						}
					}
				}
			},
		}
	}
}