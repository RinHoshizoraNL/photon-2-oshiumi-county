if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "1996 Ford Crown Victoria OCSO Unmarked"
VEHICLE.Vehicle		= "96cvpi_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
    {
		Category = "Paint",
		Options = {
            {
				Option = "Medium Willow Metallic",
				Properties = {
					Skin = 0,
					Color = Color(15, 45, 43)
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
				Option = "Portofino Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(86, 100, 130)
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
				Option = "Dark Toreador Red Metallic",
				Properties = {
					Skin = 0,
					Color = Color(58, 0, 0)
				}
			},
            {
				Option = "Medium Berry Metallic",
				Properties = {
					Skin = 0,
					Color = Color(48, 3, 12)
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
				Option = "Tungsten Gray Metallic",
				Properties = {
					Skin = 0,
					Color = Color(72, 72, 72)
				}
			},
			{
				Option = "Opal Frost Metallic",
				Properties = {
					Skin = 0,
					Color = Color(140, 150, 167)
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
				Option = "Medium Mocha Metallic",
				Properties = {
					Skin = 0,
					Color = Color(127, 108, 87)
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
						Position = Vector( -36, 28, 50 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[5] = "sentry/shared/env_cubemap_model"
						}
					},
                },
				Props = {
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -45, 68 ),
						Angles = Angle( 0, 0, 3.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -35.2, -109, 44.5 ),
						Angles = Angle( -4, 0, 5.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 35.2, -109, 44.5 ),
						Angles = Angle( 4, 0, 5.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_motorola.mdl",
						Position = Vector( 0, -102, 46.5 ),
						Angles = Angle( 0, 0, 5.5 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 0, 0),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/nypd.mdl",
						Position = Vector( 0, 120, 23.3),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
				},
			},
			{
				Option = "Detective",
				Props = {
					{
						Model = "models/schmal/antenna_motorola.mdl",
						Position = Vector( 0, -105, 46.3 ),
						Angles = Angle( 0, 0, 5.5 ),
						Scale = 1,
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
						Component = "photon_standard_sgmcvpi96",
					},
				}
			}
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
						Position = Vector( -9, 109.7, 30.4 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 0.5,
						RenderGroup = RENDERGROUP_OPAQUE,
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {},
							}
						}
					},
					{
						Component = "photon_par46_flasher_oshi",
						Position = Vector( 9, 109.7, 30.4 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 0.5,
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
		Category = "Visor Light",
		Options = {
            {
				Option = "Visor Light",
				Components = {
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( -1.6, 14.2, 62.95 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 0.6,
						Phase = 270,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( 1.6, 14.2, 62.95 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 0.6,
						Phase = 180,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_gh1_oshi",
						Position = Vector( -4.8, 14.1, 62.95 ),
						Angles = Angle( 0, 94, 180 ),
						States = { "SW" },
						Scale = 0.6,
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
						Position = Vector( 4.8, 14.1, 62.95 ),
						Angles = Angle( 0, 86, 180 ),
						States = { "SW" },
						Scale = 0.6,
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
						Position = Vector( -8, 13.9, 62.95 ),
						Angles = Angle( 0, 95, 180 ),
						Scale = 0.6,
						Phase = 90,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_gs1_oshi",
						Position = Vector( 8, 13.9, 62.95 ),
						Angles = Angle( 0, 85, 180 ),
						Scale = 0.6,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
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
						Position = Vector( -19, -77, 48 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 0.7,
						Segments = {
							["Light"] = {
								Sequences = {
									STAGE96 = sequence():Alternate(0,1,8),
								}
							},
						},
						Inputs = {
							["Vehicle.Brake"] = {
								["BRAKE"] = {}
							},
							["Emergency.Warning"] = {
								["MODE1"] = {
			                      Light = "STAGE96",
		                        },
								["MODE2"] = {
			                      Light = "STAGE96",
		                        },
								["MODE3"] = {
			                      Light = "STAGE96",
		                        },
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Inherit = "@deck_par46",
						Position = Vector( 19, -77, 48 ),
						Angles = Angle( 0, 180, 0 ),
					},
					{
						Inherit = "@deck_par46",
						Position = Vector( -13.5, -77, 48 ),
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
						Position = Vector( 13.5, -77, 48 ),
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
						Position = Vector( -19, -77, 45 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( 19, -77, 45  ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( -13.5, -77, 45 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = Vector( 0.7, 0.7, 1.5 ),
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_data.mdl",
						Position = Vector( 13.5, -77, 45  ),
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
		Category = "Wheels",
		Options = {
			{
				Option = "Hubcaps",
				BodyGroups = {
					{ BodyGroup = "hubcaps_fl", Value = 0 },
					{ BodyGroup = "hubcaps_fr", Value = 1 },
					{ BodyGroup = "hubcaps_rl", Value = 1 },
					{ BodyGroup = "hubcaps_rr", Value = 1 },
				}
			},
			{
				Option = "Steelies missing centercaps",
				BodyGroups = {
					{ BodyGroup = "hubcaps_fl", Value = 2 },
					{ BodyGroup = "hubcaps_fr", Value = 2 },
					{ BodyGroup = "hubcaps_rl", Value = 2 },
					{ BodyGroup = "hubcaps_rr", Value = 2 },
				}
			},
			{
				Option = "Hubcaps 1 missing",
				BodyGroups = {
					{ BodyGroup = "hubcaps_fl", Value = 0 },
					{ BodyGroup = "hubcaps_fr", Value = 2 },
					{ BodyGroup = "hubcaps_rl", Value = 1 },
					{ BodyGroup = "hubcaps_rr", Value = 1 },
				}
			},
		}
	},
	{
		Category = "Equipment",
		Options = {
			{
				Option = "Equipment",
				BodyGroups = {
					{ BodyGroup = "pillars", Value = 1 },
                    { BodyGroup = "cvbadge", Value = 0 },
                    { BodyGroup = "fordbadge", Value = 0 },
					{ BodyGroup = "trim_body", Value = 0 },
                    { BodyGroup = "trim_fdoor", Value = 0 },
                    { BodyGroup = "trim_rdoor", Value = 0 },
				},
				Components = {
					{
						Component = "photon_whe_cencom_sapphire",
						Position = Vector( -0.1, 5.7, 24.7 ),
						Angles = Angle( 20.3, -90, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					}
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 7.5, 20, 57.2),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, 1.5, 0),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/rob/oldpolicepack/motorola.mdl",
						Position = Vector( 0, 21, 31.2 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 1,
						SubMaterials = {
							[0] = "rin/oshiumi_sheriff/props/mdt/mdt",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 11.5, 26.9 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.32,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 122, 19 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -125.4, 31.8 ),
						Angles = Angle( 0, 270, 00 ),
						Scale = 0.95,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_4",
						},
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 122.7, 19 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.99,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_4",
						}
					}
				}
			}
		}
	},
}
