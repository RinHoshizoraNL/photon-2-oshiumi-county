if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2019 Chevrolet Tahoe OCSO"
VEHICLE.Vehicle		= "19tahoe_sgm"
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
					{ Id = 21, Material = "rin/oshiumi_sheriff/tahoe19/patrol" }
				},
				BodyGroups = {
					{ BodyGroup = "mirrors", Value = 1 },
					{ BodyGroup = "grille", Value = 1 },
					{ BodyGroup = "wheels", Value = 1 },
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 123.5, 22.1 ),
						Angles = Angle( 4, 90, 0 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				}
			},
			{
				Option = "K-9 Unit",
				SubMaterials = {
					{ Id = 21, Material = "rin/oshiumi_sheriff/tahoe19/k9" }
				},
				BodyGroups = {
					{ BodyGroup = "mirrors", Value = 1 },
					{ BodyGroup = "grille", Value = 1 },
					{ BodyGroup = "wheels", Value = 1 },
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
					{ Id = 21, Material = "rin/oshiumi_sheriff/tahoe19/supervisor" }
				},
				BodyGroups = {
					{ BodyGroup = "mirrors", Value = 1 },
					{ BodyGroup = "grille", Value = 1 },
					{ BodyGroup = "wheels", Value = 1 },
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
					{ Id = 21, Material = "rin/oshiumi_sheriff/tahoe19/command" }
				},
				BodyGroups = {
					{ BodyGroup = "mirrors", Value = 2 },
					{ BodyGroup = "grille", Value = 1 },
					{ BodyGroup = "wheels", Value = 2 },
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
						Component = "mighty_standard_sgmtahoe",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[B] 8 9",
									[2] = "[R] 3 4 6 7",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 1, 2 ):SetTiming( 1/20 ),
								}
							}
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									RearFlashersOCSO = "STAGE3",
									Flash = "ON",
								}
							}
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
						Component = "photon_sos_nforce_54_oshi",
						Position = Vector( 0, -9.3, 90.5 ),
						Angles = Angle( 0, 0, -1 ),
						Scale = 0.98,
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT19 = sequence():Alternate(2,0,10),
			                        SIGRIGHT19 = sequence():Alternate(3,0,10),
			                        HAZARD19 = sequence():Alternate(1,0,10),
								}
							},
						},
						Inputs = {
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									Signal = "SIGLEFT19",
								},
								["RIGHT"] = { 
									Signal = "SIGRIGHT19",
								},
								["HAZARD"] = { 
									Signal = "HAZARD19",
								},
							},
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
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
						Position = Vector( -16, 117, 43.9 ),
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
						Position = Vector( 16, 117, 43.9 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			}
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
						Position = Vector( -30.2, 115.5, 22 ),
						Angles = Angle( 0, 147, 0 ),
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
						Inherit = "@bumper_mpower",
						Position = Vector( 30.2, 115.5, 22 ),
						Angles = Angle( 0, 33, 0 ),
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
						Position = Vector( -45.5, 39, 59.5 ),
						Angles = Angle( 1, 90, 2 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 1, 1.5), Angle(0, 0, 0), 1 },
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
						Position = Vector( 45.5, 39, 59.5 ),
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
						Position = Vector( -40.5, -93, 62.5 ),
						Angles = Angle( -13, 180, 0 ),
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
						Position = Vector( 40.5, -93, 62.5 ),
						Angles = Angle( -13, 0, 0 ),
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
		Category = "License Plate Lights",
		Options = {
			{
				Option = "License Plate Lights",
				Components = {
					{
						Component = "photon_sos_mpf4_lic_v",
						Position = Vector( 0, -121.2, 45.5 ),
						Angles = Angle( 0, -90, 0 ),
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
		Category = "Spotlight",
		Options = {
			{
				Option = "Pillar",
				Components = {
					{
						Component = "photon_whe_par46_left",
						Position = Vector( -37, 40.5, 68 ),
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
						Position = Vector( 0, -9.7, 91.6 ),
						Angles = Angle( 0, 0, 0 ),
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
						Position = Vector( 0, 115.5, 37.55 ),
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
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 0 },
					{ BodyGroup = "windowbars", Value = 1 },
					{ BodyGroup = "partition", Value = 0 },
					{ BodyGroup = "lightbar", Value = 1 },
					{ BodyGroup = "console", Value = 1 },
					{ BodyGroup = "ions", Value = 1 },
					{ BodyGroup = "dominator", Value = 1 },
					{ BodyGroup = "keychain", Value = 0 },
					{ BodyGroup = "partition", Value = 1 },
					{ BodyGroup = "trunk_badge", Value = 1 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 6.4, 21.5, 55 ),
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
						Position = Vector( 8.5, 26.8, 77 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 21, 41.7 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.34,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 12, 39 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, 8, 14),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, 0, 87.5 ),
						Angles = Angle( 0, 0, -2 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -11.7, -50, 87.7 ),
						Angles = Angle( -1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 11.7, -50, 87.7 ),
						Angles = Angle( 1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 20.7, -98, 86.65 ),
						Angles = Angle( -2, 90, 4 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -123.1, 47 ),
						Angles = Angle( 0, 270, 00 ),
						Scale = 1.02,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/schmal/antenna_pod_data.mdl",
						Position = Vector( -28.7, -9.5, 85.5 ),
						Angles = Angle( -1.5, 90, -6 ),
						Scale = Vector( 1.3, 0.35, 0.7 ),
						SubMaterials = {
							[0] = "sentry/13caprice/black",
						},
					},
					{
						Model = "models/schmal/antenna_pod_data.mdl",
						Position = Vector( 28.7, -9.5, 85.5 ),
						Angles = Angle( -1.5, 90, 6 ),
						Scale = Vector( 1.3, 0.35, 0.7 ),
						SubMaterials = {
							[0] = "sentry/13caprice/black",
						},
					},
				}
			}
		}
	},
}