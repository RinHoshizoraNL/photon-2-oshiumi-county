if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2021 Chevrolet Tahoe OCSO"
VEHICLE.Vehicle		= "21tahoe_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/tahoe21/patrol" }
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 117.7, 29 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				}
			},
			{
				Option = "K-9 Unit",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/tahoe21/k9" }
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
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 20, Material = "rin/oshiumi_sheriff/tahoe21/supervisor" }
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
					{ Id = 20, Material = "rin/oshiumi_sheriff/tahoe21/command" }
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
						Component = "samm_21_tahoe_lighting",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[R] 12 13",
									[2] = "[B] 10 11",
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
								["MODE3"] = {
									RearFlashersOCSO = "STAGE3",
									Highbeams = "STAGE3",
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
						Position = Vector( 0.0, -10, 93.7 ),
						Angles = Angle( -1.5, -90, 0 ),
						Scale = 0.94,
						BodyGroups = {
							["stealth"] = 1,
						},
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT21 = { 2,2,2,2,2,2,2,0,0,0,0,0,0,0 },
			                        SIGRIGHT21 = { 3,3,3,3,3,3,3,0,0,0,0,0,0,0 },
			                        HAZARD21 = { 1,1,1,1,1,1,1,0,0,0,0,0,0,0 },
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
						Position = Vector( -13, 114.7, 48.8 ),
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
						Position = Vector( 13, 114.7, 48.8 ),
						Angles = Angle( 0, 81, 0 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 19, 113.65, 48.8 ),
						Angles = Angle( 0, 79, 0 ),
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
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( -19, 113.65, 48.8 ),
						Angles = Angle( 0, 101, 0 ),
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
						Position = Vector( -35.6, 107, 33.5 ),
						Angles = Angle( 3, 132, 5 ),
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
						Position = Vector( 35.6, 107, 33.5 ),
						Angles = Angle( 3, 48, -5 ),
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
						Position = Vector( -46.5, 38.5, 59.7 ),
						Angles = Angle( 1, 90, 2 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 1, 1.5), Angle(0, 0, 0), 1 },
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
						Position = Vector( 46.5, 38.5, 59.7 ),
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
						Angles = Angle( 0, 180, -1 ),
						Position = Vector( -37, -95, 68.9 ),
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
						Angles = Angle( 0, 0, 1 ),
						Position = Vector( 37, -95, 68.9 ),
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
						Position = Vector( -37, -95, 68.9 ),
						Angles = Angle( 0, 180, -1 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 37, -95, 68.9 ),
						Angles = Angle( 0, 0, 1 ),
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
						Position = Vector( 0, -123.5, 50.2 ),
						Angles = Angle( -12, -90, 0 ),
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
				Option = "Pillar Spotlight",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -36.5, 38, 72 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[7] = "sentry/shared/env_cubemap_model"
						}
					},
				},
			},
			{
				Option = "Roof",
				Components = {
					{
						Component = "photon_golight_2000gt",
						Position = Vector( 0, -10, 94 ),
						Angles = Angle( 0, 0, -1.5 ),
						Scale = 1,
						Color = Color(0, 0, 0),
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
						Position = Vector( 0, 110, 40 ),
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
						Position = Vector( 6.5, 19, 58 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 0.9,
						Options = {
							Pole = 0,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win11",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_sos_nergy",
						Position = Vector( 0, 12, 41 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE
					}
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 29.5, 79 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 20.9, 43.8 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.34,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30, 90.9 ),
						Angles = Angle( 0, 0, 0.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -7.5, -45, 90.8 ),
						Angles = Angle( -1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 7.5, -45, 90.8 ),
						Angles = Angle( 1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/anemolis/props/antennas/anemolis_antenna6.mdl",
						Position = Vector( 0, -80, 91.2 ),
						Angles = Angle( -2, 90, 0 ),
						Scale = 0.95,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 3.5, 17),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector(1.05, 1, 1.1),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, 8, 16),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -125.3, 52.5 ),
						Angles = Angle( -11, 270, 0 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 117, 29 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_data.mdl",
						Position = Vector( -27.6, -10, 89.5 ),
						Angles = Angle( 1.5, 90, -6 ),
						Scale = Vector( 1.3, 0.35, 0.7 ),
						SubMaterials = {
							[0] = "sentry/13caprice/black",
						},
					},
					{
						Model = "models/schmal/antenna_pod_data.mdl",
						Position = Vector( 27.6, -10, 89.5 ),
						Angles = Angle( 1.5, 90, 6 ),
						Scale = Vector( 1.3, 0.35, 0.7 ),
						SubMaterials = {
							[0] = "sentry/13caprice/black",
						},
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, -92, 17),
						Angles = Angle( 0, 180, 0 ),
						Scale = Vector(0.89, 1, 1.1),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/anm_trunk_locker/anm_trunk_locker_3.mdl",
						Position = Vector( 0, -75, 59),
						Angles = Angle( 0, -90, 0 ),
						Scale = Vector(0.7, 0.6, 0.9),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -16, -105, 40.7 ),
						Angles = Angle( 0, 10, -1 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/props_junk/TrafficCone001a.mdl",
						Position = Vector( -16, -105, 41.7 ),
						Angles = Angle( 0, -5, -1 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/anm_m4a1/anm_m4a1.mdl",
						Position = Vector( 0, -105, 30.8 ),
						Angles = Angle( 0, 150, 90 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/anm_trailer_hitch_receiver/anm_reese_trailer_receiver.mdl",
						Position = Vector( 0, -130, 11.5 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
					},
				}
			}
		}
	},
}