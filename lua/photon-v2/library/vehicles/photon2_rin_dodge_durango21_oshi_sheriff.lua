if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2021 Dodge Durango OCSO"
VEHICLE.Vehicle		= "21durango_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.SubMaterials = {
	[17] = "photon/common/blank"
}

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				Props = {
					{
						Name = "@durango_hull",
						Model = "models/schmal/dodur21_hull.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[0] = "rin/oshiumi_sheriff/durango/patrol",
						}
					},
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 116.7, 29 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						},
					},
				}
			},
			{
				Option = "Supervisor",
				Props = {
					{
						Inherit = "@durango_hull",
						SubMaterials = {
							[0] = "rin/oshiumi_sheriff/durango/supervisor",
						}
					},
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
				Props = {
					{
						Inherit = "@durango_hull",
						SubMaterials = {
							[0] = "rin/oshiumi_sheriff/durango/command",
						}
					},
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
		Category = "Lighting",
		Options = {
			{
				Option = "Default",
				Components = {
					{
						Component = "photon_standard_sgmdodur21",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "9:Tail_Red 10:Tail_Red 11:R 12:R 4:Hide [B] 19 20",
									[2] = "8:Tail_Red 14:R 7:Tail_Red 13:R",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
								}
							},
							Highbeams = {
								Sequences = {
									STAGE3 = sequence():Alternate( 3, 4, 6 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									["DRL"] = "FLASH",
									RearFlashersOCSO = "STAGE3",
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
				Option = "Soundoff mPower",
				Components = {
					{
						Component = "photon_sos_mpower_55_oshi",
						Position = Vector( 0.0, -14, 86.3 ),
						Angles = Angle( -2.5, -90, 0 ),
						Scale = 1.007,
						BodyGroups = {
							["stealth"] = 1,
						},
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT21 = sequence():Alternate( 2, 0, 10 ),
			                        SIGRIGHT21 = sequence():Alternate( 3, 0, 10 ),
			                        HAZARD21 = sequence():Alternate( 1, 0, 10 ),
								}
							},
						},
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
							},
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									Signal = "SIGLEFT21",
								},
								["RIGHT"] = { 
									Signal = "SIGRIGHT21",
								},
								["HAZARD"] = { 
									Signal = "HAZARD21",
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
						Position = Vector( -15, 105, 43.5 ),
						Angles = Angle( 0, 99, 0 ),
						Scale = 1,
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
								}
							},
							DVI = {
								Frames = {
									[0] = "[~R*0.5] 1",
									[1] = "1:~R",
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
						Position = Vector( 15, 105, 43.5 ),
						Angles = Angle( 0, 81, 0 ),
					},
				},
			},
		}
	},
	{
		Category = "Bumper Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@bumper_mpower",
						Component = "photon_sos_mpf3",
						Position = Vector( -34, 107, 28.7 ),
						Angles = Angle( 0, 120, 1 ),
						Scale = 1,
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
								}
							},
							DVI = {
								Frames = {
									[0] = "[~R*0.5] 1",
									[1] = "1:~R",
								},
								Sequences = {
									["ON"] = sequence():Sequential(0, 1):Stretch(10),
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
						Inherit = "@bumper_mpower",
						Position = Vector( 34, 107, 28.7 ),
						Angles = Angle( 0, 60, -1 ),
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
						Position = Vector( -45.2, 33, 55.8 ),
						Angles = Angle( 1, 90, 2 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 1.5, 2), Angle(0, 0, 0), 1 },
						},
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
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
					},
					{
						Inherit = "@mirror_intersector",
						Position = Vector( 45.2, 33, 55.8 ),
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
						Angles = Angle( 0, 180, 0 ),
						Position = Vector( -37, -83, 65 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									DVI = "ON:180"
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
						Angles = Angle( 0, 0, 0 ),
						Position = Vector( 37, -83, 65 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									DVI = "ON:180"
								},
								["MODE3"] = {
									Light = "STAGE3:180"
								}
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				},
				Props = {
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -37, -83, 65 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 37, -83, 65 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
				}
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
						Position = Vector( 0, -127.5, 47.2 ),
						Angles = Angle( -25, -90, 0 ),
						Scale = 1,
						States = {
							[1] = "R",
							[2] = "R",
						},
						Segments = {
							Full = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
									["BRAKE"] = { 1 },
								}
							},
							DVI = {
								Frames = {
									[0] = "[~R*0.5] 1 2",
									[1] = "1:~R 2:~R",
								},
								Sequences = {
									["ON"] = sequence():Sequential(0, 1):Stretch(10),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									DVI = "ON"
								},
								["MODE2"] = {
									DVI = "ON"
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
		Category = "Spotlight",
		Options = {
			{
				Option = "Whelen PAR46",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -37, 35, 64 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1.1,
						SubMaterials = {
							[7] = "sentry/shared/env_cubemap_model"
						}
					},
				}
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
						Position = Vector( 0, 104, 43 ),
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
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 7, 15.5, 50 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 1,
						Options = {
							Pole = 2,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win11",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_sos_nergy",
						Position = Vector( 0, 16.5, 40 ),
						Angles = Angle( 25, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE
					}
				},
				Props = {
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 3.5, 13),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector(1.05, 1, 1.1),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 10, 22, 73 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 11.4, 37 ),
						Angles = Angle( 205, 270, 0 ),
						Scale = 0.35,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30, 85 ),
						Angles = Angle( 0, 0, -0.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -8.8, -45, 85 ),
						Angles = Angle( -1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 8.8, -45, 85 ),
						Angles = Angle( 1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/anemolis/props/antennas/anemolis_antenna6.mdl",
						Position = Vector( 12.8, -90, 85.35 ),
						Angles = Angle( -1.5, 90, 2 ),
						Scale = 0.95,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -129, 49.7 ),
						Angles = Angle( -25, 270, 0 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 116, 29 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, -92, 13),
						Angles = Angle( 0, 180, 0 ),
						Scale = Vector(1, 1, 1.1),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/anm_trunk_locker/anm_trunk_locker_3.mdl",
						Position = Vector( 0, -76, 59),
						Angles = Angle( 0, -90, 0 ),
						Scale = Vector(0.7, 0.55, 0.8),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -14, -110, 46 ),
						Angles = Angle( 0, 10, -1 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -14, -110, 47 ),
						Angles = Angle( 0, -5, -1 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			}
		}
	},
}