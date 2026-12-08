if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2010 Ford Crown Victoria OCSO Unmarked"
VEHICLE.Vehicle		= "cvpi_hd_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

local trimringx		= 3

VEHICLE.Equipment = {
	{
		Category = "Paint",
		Options = {
            {
				Option = "Deep Wedgewood Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(1,12,32)
				}
			},
			{
				Option = "Norsea Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(30,56,82)
				}
			},
			{
				Option = "Light Ice Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(127, 150, 156)
				}
			},
			{
				Option = "Aspen Green Metallic",
				Properties = {
					Skin = 0,
					Color = Color(12, 32, 26)
				}
			},
			{
				Option = "Dark Toreador Red Metallic",
				Properties = {
					Skin = 0,
					Color = Color(58, 0, 0)
				}
			},
            {
				Option = "Dark Cherry Red Metallic",
				Properties = {
					Skin = 0,
					Color = Color(27, 0, 0)
				}
			},
			{
				Option = "Medium Titanium Metallic",
				Properties = {
					Skin = 0,
					Color = Color(30, 30, 30)
				}
			},
			{
				Option = "Silver Birch Metallic",
				Properties = {
					Skin = 0,
					Color = Color(153, 153, 153)
				}
			},
			{
				Option = "Smokestone Metallic",
				Properties = {
					Skin = 0,
					Color = Color(156, 153, 145)
				}
			},
			{
				Option = "Black",
				Properties = {
					Skin = 0,
					Color = Color(0, 0, 0)
				}
			},
			{
				Option = "Performance White",
				Properties = {
					Skin = 0,
					Color = Color(255, 255, 255)
				}
			},
        }
	},
	{
		Category = "Setup",
		Options = {
			{
				Option = "Highway Patrol",
				Components = {
					{
						Component = "photon_par46_left",
						Position = Vector( -35.06, 26.46, 49.282 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[5] = "sentry/shared/env_cubemap_model"
						}
					}
                },
				Props = {
					{
						Model = "models/gandhi/props/nypd.mdl",
						Position = Vector( 0, 117, 21.1),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -35, 67.8 ),
						Angles = Angle( 0, 0, 2.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -35, -105, 45 ),
						Angles = Angle( -2, 0, 4 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 35, -105, 45 ),
						Angles = Angle( 2, 0, 4 ),
						Scale = 1,
					},
				},
				BodyGroups = {
					{ BodyGroup = "door_l_notch", Value = 0 },
					{ BodyGroup = "door_r_notch", Value = 1 },
					{ BodyGroup = "partition", Value = 0 },
				}
			},
			{
				Option = "Detective",
				BodyGroups = {
					{ BodyGroup = "door_l_notch", Value = 1 },
					{ BodyGroup = "door_r_notch", Value = 1 },
					{ BodyGroup = "partition", Value = 1 },
				}
			},
		}
	},
	{
		Category = "License Plates",
		Options = {
			{
				Option = "2011",
				Props = {
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 49.2, -9.8, 0 ),
						Angles = Angle( 0, 12, -90 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						},
						FollowBone = "trunk"
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 118.8, 18.2 ),
						Angles = Angle( 6.5, 90, 0 ),
						Scale = 0.97,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						}
					}
				},
			},
			{
				Option = "2010",
				Props = {
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 49.2, -9.8, 0 ),
						Angles = Angle( 0, 12, -90 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_1",
						},
						FollowBone = "trunk"
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 118.8, 18.2 ),
						Angles = Angle( 6.5, 90, 0 ),
						Scale = 0.97,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_1",
						}
					}
				},
			},
		}
	},
	{
		Category = "Flashers",
		Options = {
			{
				Option = "Flashers",
				Components = {
					{
						Component = "photon_standard_cvpi10",
						Segments = {
							["Headlight_flashers"] = {
								Frames = {
									[4] = "[PASS] 1 21 19 9 11 30 2 22 20 10 12 31"
								},
								Sequences = {
									STAGE3 = sequence():Alternate(1,2,6),
									CUT = { 4 }
								}
							},
							["Rear_flashers_SCPD"] = {
								Off = "OFF",
								Frames = {
									[1] = "15:~RI 16:~RI",
									[2] = "[W] 17 18",
									[3] = "[PASS] 15 16 17 18"
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 1, 2 ):SetTiming( 1/20 ),
									CUT = { 3 }
								}
							}
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = { 
									Headlight_flashers = "STAGE3",
									Rear_flashers_SCPD = "STAGE3"
								}
							},
							["Emergency.Cut"] = {
								["FRONT"] = { Headlight_flashers = "CUT" },
								["REAR"] = { Rear_flashers_SCPD = "CUT" }
							}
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
						Component = "photon_sos_intersector_surf",
						Position = Vector( -35.5, 103.5, 27.4 ),
						Angles = Angle( 2, 45, 0 ),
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
						Position = Vector( 35.5, 103.5, 27.4 ),
						Angles = Angle( -2, -45, 0 ),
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
		Category = "Visor Light",
		Options = {
			{
				Option = "Spectralux ILS",
				Components = {
					{
						Component = "photon_fedsig_ils_oshi",
						Position = Vector( 0, 12.5, 61 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.1,
						Options = {
							Width = 3,
							Angle = 10
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {}
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					}
				}
			},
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
						Component = "photon_whe_ion_surface_bracket",
						Position = Vector( 8.5, 107, 31.7  ),
						Angles = Angle( 181, -8, 0 ),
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
						Position = Vector( -8.5, 107, 31.7  ),
						Angles = Angle( 179, 8, 0 ),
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
		Category = "Mirror Lights",
		Options = {
			{
				Option = "Whelen TIR3",
				Components = {
					{
						Name = "@mirror_tir3",
						Component = "anemolis_whelen_tir3",
						Position = Vector( 46, 26.4, 47.5 ),
						Angles = Angle( 0, -24, -2 ),
						Scale = 1,
						States = { "R" },
						Segments = {
							LightOshi = {
								Frames = {
									[1] = "1"
								},
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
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
						Inherit = "@mirror_tir3",
						Position = Vector( -46, 26.4, 47.5 ),
						Angles = Angle( 0, 24, -2 ),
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
			}
		}
	},
	{
		Category = "Rear Deck Lights",
		Options = {
			{
				Option = "Federal Signal Cudas",
				Components = {
					{
						Name = "@deck_cuda",
						Component = "photon_fedsig_cuda_oshi_no_brake",
						Position = Vector( -22, -75, 49.75  ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									fedsig_cuda = "CODE"
								},
								["MODE2"] = {
									fedsig_cuda = "CODE"
								},
								["MODE3"] = {
									fedsig_cuda = "CODE"
								},
							},
						}
					},
					{
						Inherit = "@deck_cuda",
						Position = Vector( 22, -75, 49.75  ),
						Angles = Angle( 0, 180, 0 ),
					},
					{
						Inherit = "@deck_cuda",
						Position = Vector( -16.5, -75, 49.75  ),
						Angles = Angle( 0, 180, 0 ),
						States = {[1] = "B",},
						Phase = 180,
					},
					{
						Inherit = "@deck_cuda",
						Position = Vector( 16.5, -75, 49.75  ),
						Angles = Angle( 0, 180, 0 ),
						States = {[1] = "B",},
						Phase = 180,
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
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 0 },
					{ BodyGroup = "rearfascia", Value = 1 },
					{ BodyGroup = "spotlight_l", Value = 1 },
					{ BodyGroup = "spotlight_r", Value = 1 },
					{ BodyGroup = "windowbars", Value = 0 },
					{ BodyGroup = "doortrim", Value = 2 },
					{ BodyGroup = "trunkemblem", Value = 0 },
					{ BodyGroup = "mirrors", Value = 0 },
					{ BodyGroup = "bumperf_chrome", Value = 0 },
					{ BodyGroup = "bumperr_chrome", Value = 0 },
					{ BodyGroup = "reartrim", Value = 1 },
					{ BodyGroup = "handles", Value = 1 },
					{ BodyGroup = "trunkmodel", Value = 1 },
					{ BodyGroup = "grille", Value = 1 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 6.5, 13.5, 40 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 1,
						Options = {
							Pole = 2,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win7",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					}
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 4.5, 19.5, 55.5),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/photon_ex/controllers/fedsig_scsb.mdl",
						Position = Vector( 0, 4.1, 25 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 12.9, 28 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.32,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Name = "@trunk_antenna",
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 25, 2.75, 0 ),
						Angles = Angle( 180, -2.5, -90 ),
						Scale = 1,
						Color = Color(0, 0, 0),
						FollowBone = "trunk"
					},
				}
			}
		}
	},
	{
		Category = "Wheels",
		Options = {
			{
				Option = "Hubcaps",
				BodyGroups = {
					{ BodyGroup = "hubcaps", Value = 0 },
				}
			},
		}
	},
}