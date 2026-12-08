if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2013 Ford Explorer OCSO"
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
				Option = "Patrol",
				SubMaterials = {
					{ Id = 8, Material = "rin/oshiumi_sheriff/explorer13/patrol" }
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 121, 23.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.04,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						},
					}
				}
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 8, Material = "rin/oshiumi_sheriff/explorer13/supervisor" },
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				}
			},
			{
				Option = "Command",
				SubMaterials = {
					{ Id = 8, Material = "rin/oshiumi_sheriff/explorer13/command" }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit_white",
						}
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
									RearFlashersOCSO = "STAGE3",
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
		Category = "Fog Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@hidaway",
						Component = "photon_sos_mpf4x2",
						Position = Vector( -34.75, 110.2, 13.3 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.65,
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
						Position = Vector( 34.75, 110.2, 13.3 ),
						Angles = Angle( 0, 90, 0 ),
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
						Component = "photon_sos_nforce_48_oshi",
						Position = Vector( 0, -13.5, 83.7 ),
						Angles = Angle( 0, 0, -1.5 ),
						Scale = 1.1,
						SubMaterials = {
							[3] = "sentry/props/nforce/top_red",
							[4] = "sentry/props/nforce/top_red",
						},
						Bones = {
							["foot_l"] =	{ Vector( 2.5, 0, 0.2 ), Angle( 0, 0, 0 ), 1 },
							["foot_r"] =	{ Vector( -2.5, 0, 0.2 ), Angle( 0, 0, 0 ), 1 },
						},
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT13 = sequence():Alternate(2,0,8),
			                        SIGRIGHT13 = sequence():Alternate(1,0,8),
			                        HAZARD13 = sequence():Alternate(3,0,8),
								}
							},
						},
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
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
						Position = Vector( -12, 115, 31.3 ),
						Angles = Angle( 0, 98, 0 ),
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
						Position = Vector( 12, 115, 31.3 ),
						Angles = Angle( 0, 82, 0 ),
					},
				},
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
						Position = Vector( -47, 37, 51.6 ),
						Angles = Angle( 2, 90, 0 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 2, 2.5), Angle(0, 0, 0), 1 },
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
						Position = Vector( 47, 37, 51.6 ),
						Angles = Angle( -2, -90, 0 ),
					},
				},
			}
		}
	},
	{
		Category = "License Plate Lights",
		Options = {
			{
				Option = "License Plate Lights",
				Components = {
					{
						Component = "photon_sos_mpf4_lic_v",
						Position = Vector( 0, -121.5, 43 ),
						Angles = Angle( -8, -90, 0 ),
						Scale = 1,
						States = {
							[1] = "R",
							[2] = "R",
						},
						Segments = {
							Full = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
									["SLOW"] = { 0,0,0,0,1,1,1,1 },
									["BRAKE"] = { 1 },
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									Full = "SLOW"
								},
								["MODE2"] = {
									Full = "SLOW"
								},
								["MODE3"] = {
									Full = "STAGE3"
								}
							},
							["Vehicle.Brake"] = {
								["BRAKE"] = {
									Full = "BRAKE"
								}
							},
						},
					}
				},
			}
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
						Position = Vector( 0, 113.5, 33 ),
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
		Category = "Spotlights",
		Options = {
			{
				Option = "PAR46 LED",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -39, 38, 60 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1.1,
						SubMaterials = {
							[7] = "sentry/shared/env_cubemap_model"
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
				BodyGroups = {
					{ BodyGroup = "Badge_flex", Value = 1 },
					{ BodyGroup = "Grille", Value = 2 },
				},
				SubMaterials = {
					{ Id = 7, Material = "photon/common/blank" }
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 7.8, 19.5, 45 ),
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
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 7.7, 29.2 ),
						Angles = Angle( 32, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30.5, 81.15 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -9.5, -50, 80.8 ),
						Angles = Angle( -1, 0, 1 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 9.5, -50, 80.8 ),
						Angles = Angle( 1, 0, 1 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -80, 80.4 ),
						Angles = Angle( -3, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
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