
if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2020 Ford Explorer OCSO"
VEHICLE.Vehicle		= "20fpiu_new_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

local trimringx		= 1.7

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/explorer20/patrol" }
				},
				Props = {
				    {
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 120.7, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						},
					}
				},
				Components = {
					{
						Name = "@grille_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -13, 114.5, 45 ),
						Angles = Angle( 0, 98, 1 ),
						Scale = 1,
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
						Position = Vector( 13, 114.5, 45 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			},
			{
				Option = "Highway Patrol",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/explorer20/highway" }
				},
				Props = {
				    {
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_arrive",
						}
					},
					{
						Model = "models/sentry/props/westin_36-2125.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1
					},
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -11, 117.3, 53.5 ),
						Angles = Angle( 0, 90, 0 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 11, 117.3, 53.5 ),
						Angles = Angle( 0, 90, 0 ),
					},
					{
						Name = "@pushbar_mpowerx2",
						Component = "photon_sos_mpf4x2",
						Position = Vector( -17, 122.5, 39 ),
						Angles = Angle( 0, 180, 90 ),
						Scale = 1,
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
						Inherit = "@pushbar_mpowerx2",
						Position = Vector( 17, 122.5, 39 ),
						Angles = Angle( 0, 0, 90 ),
					},
				},
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/explorer20/supervisor" }
				},
				Props = {
				    {
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -13, 114.5, 45 ),
						Angles = Angle( 0, 98, -1 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 13, 114.5, 45 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			},
			{
				Option = "Command",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/explorer20/command" }
				},
				Props = {
				    {
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit_white",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -13, 114.5, 45 ),
						Angles = Angle( 0, 98, -1 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 13, 114.5, 45 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			},
			{
				Option = "Recruitment",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/explorer20/recruitment" }
				},
				Props = {
				    {
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -13, 114.5, 45 ),
						Angles = Angle( 0, 98, -1 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 13, 114.5, 45 ),
						Angles = Angle( 0, 82, -1 ),
					},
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
						Component = "photon_standard_sgmfpiu20",
						Segments = {
							Fog = {
								Frames = {
									[1] = "[R] 22 24 23 25",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
									SLOW = { 1,1,1,1,0,0,0,0 },
								}
							},
							ReverseFlasher = {
								Frames = {
									[6] = "[B] RevL RevR",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 6, 0 ):SetTiming( 1/20 ),
								}
							},
							TailFlasher = {
								Frames = {
									[1] = "TailL TailR",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Fog = "SLOW"
								},
								["MODE3"] = {
									HighBeamL = "WIGWAG",
			                        HighBeamR = "WIGWAG",
			                        HeadlightL = "WIGWAG",
			                        HeadlightR = "WIGWAG",
									Fog = "STAGE3",
									ReverseFlasher = "STAGE3",
									TailFlasher = "STAGE3",
								}
							}
						}
					}
				}
			}
		}
	},
	{
		Category = "Hide-A-Way",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@hidaway",
						Component = "photon_sos_mpf4",
						Position = Vector( -40.6, 91, 51 ),
						Angles = Angle( -10, 163, 2 ),
						Scale = 1,
						States = {
							[1] = "W",
						},
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/30 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									Light = "STAGE3"
								}
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Inherit = "@hidaway",
						Position = Vector( 40.6, 91, 51 ),
						Angles = Angle( -10, 17, -2 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									Light = "STAGE3:180"
								}
							},
						},
					},
				},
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
						Component = "photon_sos_nforce_54_oshi",
						Position = Vector( 0, -15, 87.55 ),
						Angles = Angle( 0, 0, -1 ),
						Scale = 1.029,
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
							},
							["Vehicle.Signal"] = {
								["LEFT"] = {},
								["RIGHT"] = {},
								["HAZARD"] = {},
							},
						},
					},
				}
			}
		}
	},
	{
		Category = "Mirror Lights",
		Options = {
			{
				Option = "Soundoff Intersector",
				Components = {
					{
						Name = "@mirror_intersector",
						Component = "photon_sos_intersector_surf",
						Position = Vector( -45.5, 34.5, 57.3 ),
						Angles = Angle( 1, 90, 2 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 1, 1), Angle(0, 0, 0), 1 },
						},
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
						Inherit = "@mirror_intersector",
						Position = Vector( 45.5, 34.5, 57.3 ),
						Angles = Angle( -1, -90, 2 ),
					},
				},
			}
		}
	},
	{
		Category = "Rear Quarter Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Inherit = "@grille_mpower",
						Angles = Angle( -13, 180+8, 1 ),
						Position = Vector( -38.7, -95, 64.2 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Light = "SLOW"
								},
								["MODE3"] = {
									Light = "STAGE3:180"
								}
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Inherit = "@grille_mpower",
						Angles = Angle( -13, -8, 0 ),
						Position = Vector( 38.7, -95, 64.2 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Light = "SLOW"
								},
								["MODE3"] = {
									Light = "STAGE3:180"
								}
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				},
			}
		}
	},
	{
		Category = "Rear Lighting",
		Options = {
            {
				Option = "Soundoff Ford 96T",
				Components = {
					{
						Component = "photon_sos_ford96t_oshi",
						Position = Vector( 0, -110.4, 78.1 ),
						Angles = Angle( 0, -90, 0 ),
						Bones = {
							["ford_96t_left"] = { Vector( 0, -20.9, 0 ), Angle( 0, -13.635, 0 ) },
							["ford_96t_right"] = { Vector( 0, 20.9, 0 ), Angle( 0, 13.635, 0 ) },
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
				Option = "Soundoff nErgy 400",
				Components = {
					{
						Name = "@siren_speaker",
						Component = "siren_prototype",
						Model = "models/gandhi/props/100j.mdl",
						Position = Vector( 0, 115, 40.7 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.9,
						Siren = "sos_nergy400",
						Templates = {
							["Sound"] = { 
								Tone = {
									DSP = 0,
									Pitch = 100
								}
							}
						},
					},
				}
			}
		}
	},
	{
		Category = "Spotlight",
		Options = {
			{
				Option = "Spotlight",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -39.4, 37, 63 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1.1,
						SubMaterials = {
							[7] = "sentry/shared/env_cubemap_model"
						}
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
				SubMaterials = {
					{ Id = 3, Material = "photon/common/blank" },
				},
				BodyGroups = {
					{ BodyGroup = "foglights", Value = 1 },
					{ BodyGroup = "console", Value = 1 },
					{ BodyGroup = "laptop", Value = 1 },
					{ BodyGroup = "pushbar", Value = 0 },
					{ BodyGroup = "interceptorbadge", Value = 1 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 7.8, 19, 50 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 0.9,
						Options = {
							Pole = 0,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win11",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				},
				Props = {
					{
						Model = "models/schmal/sgm_fpiu20_win.mdl",
						Position = Vector(),
						Angles = Angle(0, 0, 0),
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/explorer20/ocso_glass"
						}
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -126.67, 49 ),
						Angles = Angle( -12, 270, 00 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 120, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30.5, 86.15 ),
						Angles = Angle( 0, 0, 1 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -9.5, -50, 85.25 ),
						Angles = Angle( -1, 0, 1.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 9.5, -50, 85.25 ),
						Angles = Angle( 1, 0, 1.5 ),
						Scale = 1,
					},
					{
						Model = "models/anemolis/props/antennas/anemolis_antenna6.mdl",
						Position = Vector( 0, -70, 85.7 ),
						Angles = Angle( -3, 90, 0 ),
						Scale = 0.95,
					},
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, 6.5, 14),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 23, 74 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 19.4, 42 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.34,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 10.5, 39 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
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
					{ BodyGroup = "hubcaps", Value = 1 },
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
