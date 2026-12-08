if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2016 Ford Explorer OCSO"
VEHICLE.Vehicle		= "sm16fpiu"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

VEHICLE.SubMaterials = {
	[5] = "photon/common/blank",
	[28] = "photon/common/blank",
}

local sequence = Photon2.SequenceBuilder.New

local trimringx		= -8.2

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				SubMaterials = {
					{ Id = 15, Material = "rin/oshiumi_sheriff/explorer16/patrol" }
				},
                Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 118.8, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.06,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						},
					}
                }
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 15, Material = "rin/oshiumi_sheriff/explorer16/supervisor" }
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
					{ Id = 15, Material = "rin/oshiumi_sheriff/explorer16/command" }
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
						Component = "photon_standard_smfpiu16",
						Segments = {
							HighBeam_L = {
								Sequences = {
									STAGE3 = sequence():Alternate( 1, 0, 6 ),
								}
							},
							HighBeam_R = {
								Sequences = {
									STAGE3 = sequence():Alternate( 0, 1, 6 ),
								}
							},
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[R] 13 14",
									[2] = "[W] 11 12",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = {
									HighBeam_L = "STAGE3",
									HighBeam_R = "STAGE3",
									RearFlashersOCSO = "STAGE3",
								}
							},
						}
					}
				}
			},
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
						Position = Vector( -37, 99, 41.85 ),
						Angles = Angle( 0, 145, 2 ),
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
						Position = Vector( 37, 99, 41.85 ),
						Angles = Angle( 0, 40, -2 ),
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
						Position = Vector( 0, -12, 86.4 ),
						Angles = Angle( 0, 0, -2 ),
						Scale = 1.05,
						Bones = {
									["foot_l"] = { Vector( -2.4, 0, 0 ), Angle(), 1 },
									["foot_r"] = { Vector( 2.4, 0, 0 ), Angle(), 1 }
						},
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT16 = sequence():Alternate(2,0,8),
			                        SIGRIGHT16 = sequence():Alternate(1,0,8),
			                        HAZARD16 = sequence():Alternate(3,0,8),
								}
							},
						},
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
							},
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									Signal = "SIGLEFT16",
								},
								["RIGHT"] = { 
									Signal = "SIGRIGHT16",
								},
								["HAZARD"] = { 
									Signal = "HAZARD16",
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
						Position = Vector( -14.5, 115, 32.3 ),
						Angles = Angle( 0, 96, 0 ),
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
						Position = Vector( 14.5, 115, 32.3 ),
						Angles = Angle( 0, 84, 0 ),
					},
				},
				Props = {
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -14.5, 115, 32.3 ),
						Angles = Angle( 0, 96, 0 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 14.5, 115, 32.3 ),
						Angles = Angle( 0, 84, 0 ),
						Scale = 1,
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
						Position = Vector( -47, 37, 55 ),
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
						Position = Vector( 47, 37, 55 ),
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
						Position = Vector( 0, -118.5, 47.7 ),
						Angles = Angle( -17.5, -90, 0 ),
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
						Position = Vector( 0, 113.5, 32.2 ),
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
				Option = "PAR46 LED",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -39, 41, 62 ),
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
					{ BodyGroup = "bobblehead", Value = 6 },
					{ BodyGroup = "pushbar", Value = 0 },
                    { BodyGroup = "rear seats", Value = 0 },
				},
                Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 7.8, 21.5, 48 ),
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
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 28.6, 72 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 14.8, 36.7 ),
						Angles = Angle( 212, 270, 0 ),
						Scale = 0.35,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 11, 35 ),
						Angles = Angle( 32, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30.5, 84.8 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -9.5, -50, 84.9 ),
						Angles = Angle( -1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 9.5, -50, 84.9 ),
						Angles = Angle( 1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -70, 84.9 ),
						Angles = Angle( -3, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -120.5, 50 ),
						Angles = Angle( -18, 270, 00 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/schmal/sm_fpiu16_glass.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, -90, 0 ),
						SubMaterials = {
							[1] = "schmal/liveries/sm_fpiu16/lvmpd_modulate",
							[2] = "rin/oshiumi_sheriff/explorer16/ocso_glass",
						}
					}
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
					{ BodyGroup = "wheels", Value = 0 },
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