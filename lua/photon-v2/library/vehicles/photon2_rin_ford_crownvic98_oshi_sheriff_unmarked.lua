if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "1998 Ford Crown Victoria OCSO Unmarked"
VEHICLE.Vehicle		= "cvpi_hd_98_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Paint",
		Options = {
            {
				Option = "Dark Toreador Red Metallic",
				Properties = {
					Skin = 0,
					Color = Color(58, 0, 0)
				}
			},
			{
				Option = "Medium Wedgewood Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(19,35,53)
				}
			},
			{
				Option = "Arctic Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(99,123,124)
				}
			},
			{
				Option = "Light Denim Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(108, 118, 138)
				}
			},
			{
				Option = "Deep Jewel Green Metallic",
				Properties = {
					Skin = 0,
					Color = Color(4, 25, 15)
				}
			},
			{
				Option = "Dark Tourmaline Metallic",
				Properties = {
					Skin = 0,
					Color = Color(4, 25, 24)
				}
			},
			{
				Option = "Medium Willow Metallic",
				Properties = {
					Skin = 0,
					Color = Color(15, 45, 43)
				}
			},
			{
				Option = "Medium Graphite Metallic",
				Properties = {
					Skin = 0,
					Color = Color(48, 48, 48)
				}
			},
			{
				Option = "Silver Frost Metallic",
				Properties = {
					Skin = 0,
					Color = Color(168, 168, 168)
				}
			},
			{
				Option = "Mocha Frost Metallic",
				Properties = {
					Skin = 0,
					Color = Color(174, 168, 150)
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
					{ BodyGroup = "rearfascia", Value = 0 },
					{ BodyGroup = "mirrors", Value = 0 },
					{ BodyGroup = "doortrim", Value = 0 },
					{ BodyGroup = "keypad", Value = 0 },
				}
			},
			{
				Option = "Detective",
				BodyGroups = {
					{ BodyGroup = "door_l_notch", Value = 1 },
					{ BodyGroup = "door_r_notch", Value = 1 },
					{ BodyGroup = "partition", Value = 1 },
					{ BodyGroup = "rearfascia", Value = 1 },
					{ BodyGroup = "mirrors", Value = 1 },
					{ BodyGroup = "doortrim", Value = 2 },
					{ BodyGroup = "keypad", Value = 1 },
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
						Component = "photon_standard_cvpi98_4bulb",
						Segments = {
							["Headlight_flashers"] = {
								Sequences = {
									STAGE3 = sequence():Alternate(1,2,6),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = { 
									Headlight_flashers = "STAGE3",
									Taillight_flashers = "FLASH3",
								}
							},
						}
					},
				}
			}
		}
	},
	{
		Category = "Visor Light",
		Options = {
            {
				Option = "Visor Light",
				Components = {
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( -1.8, 13.9, 62.95 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 0.7,
						Phase = 270,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( 1.8, 13.9, 62.95 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 0.7,
						Phase = 180,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_gh1_oshi",
						Position = Vector( -5.4, 13.8, 62.95 ),
						Angles = Angle( 0, 94, 180 ),
						States = { "SW" },
						Scale = 0.7,
						Phase = 180,
						RenderGroup = RENDERGROUP_OPAQUE,
						SubMaterials = {
							[2] = "sentry/shared/glass"
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE2"] = {}
							},
						}
					},
					{
						Component = "photon_fedsig_gh1_oshi",
						Position = Vector( 5.4, 13.8, 62.95 ),
						Angles = Angle( 0, 86, 180 ),
						States = { "SW" },
						Scale = 0.7,
						RenderGroup = RENDERGROUP_OPAQUE,
						SubMaterials = {
							[2] = "sentry/shared/glass"
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE2"] = {}
							},
						}
					},
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( -9, 13.5, 62.95 ),
						Angles = Angle( 0, 95, 180 ),
						Scale = 0.7,
						Phase = 90,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( 9, 13.5, 62.95 ),
						Angles = Angle( 0, 85, 180 ),
						Scale = 0.7,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			},
		}
	},
	{
		Category = "Grille Lights",
		Options = {
            {
				Option = "Grille Lights",
				Components = {
					{
						Component = "photon_par46_flasher_oshi",
						Position = Vector( -8.5, 107, 27.5 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 0.7,
						RenderGroup = RENDERGROUP_OPAQUE,
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {},
							}
						}
					},
					{
						Component = "photon_par46_flasher_oshi",
						Position = Vector( 8.5, 107, 27.5 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 0.7,
						RenderGroup = RENDERGROUP_OPAQUE,
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {},
							}
						}
					},
                },
			},
		}
	},
	{
		Category = "Rear Deck Lights",
		Options = {
            {
				Option = "Rear Deck Lights",
				Components = {
					{
						Name = "@deck_par46",
						Component = "photon_par46_flasher_oshi",
						Position = Vector( -19, -77, 49 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 0.7,
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
							},
							["Emergency.Warning"] = {
								["MODE1"] = {
			                      Light = "HALOGEN"
		                        },
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Inherit = "@deck_par46",
						Position = Vector( 19, -77, 49 ),
						Angles = Angle( 0, 180, 0 ),
					},
					{
						Inherit = "@deck_par46",
						Position = Vector( -13.5, -77, 49 ),
						Angles = Angle( 0, 180, 0 ),
						Phase = 180,
						States = {
							[1] = "A",
						},
						SubMaterials = {
							[3] = "schmal/photon/fedsig_visionslr/lens_pod_4"
						}
					},
					{
						Inherit = "@deck_par46",
						Position = Vector( 13.5, -77, 49 ),
						Angles = Angle( 0, 180, 0 ),
						Phase = 180,
						States = {
							[1] = "A",
						},
						SubMaterials = {
							[3] = "schmal/photon/fedsig_visionslr/lens_pod_4"
						}
					},
                },
				Props = {
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( -19, -77, 46 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( 19, -77, 46  ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( -13.5, -77, 46 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( 13.5, -77, 46  ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				},
			},
		}
	},
	{
		Category = "Siren",
		Options = {
			{
				Option = "Whelen Gamma",
				Components = {
					{
						Component = "siren_prototype",
						Model = "models/gandhi/props/es100.mdl",
						Position = Vector( 0, 100, 29.3 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						Siren = "whelen_gamma",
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
		Category = "Rain Guards",
		Options = {
			{
				Option = "Rain Guards",
				BodyGroups = {
					{ BodyGroup = "rainguards", Value = 1 },
				},
			},
			{
				Option = "None",
				BodyGroups = {
					{ BodyGroup = "rainguards", Value = 0 },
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
					{ BodyGroup = "spotlight_l", Value = 1 },
					{ BodyGroup = "spotlight_r", Value = 1 },
					{ BodyGroup = "windowbars", Value = 0 },
					{ BodyGroup = "4bulb_tails", Value = 1 },
					{ BodyGroup = "grille", Value = 1 },
					{ BodyGroup = "reartrim", Value = 1 },
					{ BodyGroup = "handles", Value = 0 },
					{ BodyGroup = "trunkmodel", Value = 1 },
					{ BodyGroup = "bumperf_chrome", Value = 1 },
					{ BodyGroup = "bumperr_chrome", Value = 1 },
					{ BodyGroup = "pillars", Value = 0 },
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
							Screen = "rin/oshiumi_sheriff/props/touchbook/winxp",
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
						Model = "models/tdmcars/emergency/equipment/whelen_295slsa6.mdl",
						Position = Vector( 0, 4.6, 23.7 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 1.2,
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
						Model = "models/schmal/antenna_motorola.mdl",
						Position = Vector( 20, 2.3, 0 ),
						Angles = Angle( 180, 0, -90 ),
						Scale = 1,
						FollowBone = "trunk"
					},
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