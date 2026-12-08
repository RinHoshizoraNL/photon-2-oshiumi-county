if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2015 Dodge Charger OCSO"
VEHICLE.Vehicle		= "15charger_fm2_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

local trimringx		= 2.5

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				SubMaterials = {
					{ Id = 4, Material = "rin/oshiumi_sheriff/charger15/patrol" }
				},
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 0 }
				},
				Props = {
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 118.9, 23 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.97,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					},
					{
						Name = "@glass",
						Model = "models/anemolis/charger/glass.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[0] = "anemolis/charger/glass_dark",
						}
					},
				},
				Components = {
					{
						Name = "@grille_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -12, 115.2, 34.45 ),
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
						Position = Vector( 12, 115.2, 34.45 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			},
			{
				Option = "Highway Patrol",
				SubMaterials = {
					{ Id = 4, Material = "rin/oshiumi_sheriff/charger15/highway" }
				},
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 1 }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_arrive",
						}
					},
					{
						Inherit = "@glass",
						SubMaterials = {
							[0] = "rin/oshiumi_sheriff/charger15/glass_highway",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -10, 123.4, 40.7 ),
						Angles = Angle( 0, 90, 0 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 10, 123.4, 40.7 ),
						Angles = Angle( 0, 90, 0 ),
					},
					{
						Name = "@pushbar_mpowerx2",
						Component = "photon_sos_mpf4x2",
						Position = Vector( -16.5, 124, 30 ),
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
						Position = Vector( 16.5, 124, 30 ),
						Angles = Angle( 0, 0, 90 ),
					},
				},
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 4, Material = "rin/oshiumi_sheriff/charger15/supervisor" }
				},
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 0 }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					},
					{
						Inherit = "@glass",
						SubMaterials = {
							[0] = "anemolis/charger/glass_dark",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -12, 115.2, 34.45 ),
						Angles = Angle( 0, 96, 1 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 12, 115.2, 34.45 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			},
			{
				Option = "Command",
				SubMaterials = {
					{ Id = 4, Material = "rin/oshiumi_sheriff/charger15/command" }
				},
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 0 }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit_white",
						}
					},
					{
						Inherit = "@glass",
						SubMaterials = {
							[0] = "anemolis/charger/glass_dark",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -12, 115.2, 34.45 ),
						Angles = Angle( 0, 96, 1 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 12, 115.2, 34.45 ),
						Angles = Angle( 0, 82, -1 ),
					},
				},
			},
			{
				Option = "80's Retro",
				SubMaterials = {
					{ Id = 4, Material = "rin/oshiumi_sheriff/charger15/anniversary" }
				},
				BodyGroups = {
					{ BodyGroup = "pushbar", Value = 0 }
				},
				Props = {
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					},
					{
						Inherit = "@glass",
						SubMaterials = {
							[0] = "rin/oshiumi_sheriff/charger15/glass_retro",
						}
					}
				},
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( -12, 115.2, 34.45 ),
						Angles = Angle( 0, 96, 1 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 12, 115.2, 34.45 ),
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
						Component = "photon_standard_15charger_oshi",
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
						Component = "photon_sos_nforce_48_oshi",
						Position = Vector( 0, -15, 75.5 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
				}
			}
		}
	},
	{
		Category = "Rear Deck Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@deck_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -16, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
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
								["MODE1"] = {
									Light = "SLOW"
								},
								["MODE2"] = {
									Light = "SLOW"
								},
								["MODE3"] = {
									Light = "STAGE3"
								}
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Inherit = "@deck_mpower",
						Position = Vector( 16, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									Light = "SLOW"
								},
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
						Inherit = "@deck_mpower",
						Position = Vector( -10, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						States = { "B" },
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									Light = "SLOW:180"
								},
								["MODE2"] = {
									Light = "SLOW:180"
								},
								["MODE3"] = {
									Light = "STAGE3:180"
								}
							},
						},
					},
					{
						Inherit = "@deck_mpower",
						Position = Vector( 10, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						States = { "B" },
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									Light = "SLOW:180"
								},
								["MODE2"] = {
									Light = "SLOW:180"
								},
								["MODE3"] = {
									Light = "STAGE3:180"
								}
							},
						},
					},
				},
				Props = {
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -16, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 16, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -10, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 10, -87, 57.2 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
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
						Position = Vector( -43.7, 30.5, 49.8 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 2.4, 2), Angle(0, 0, 0), 1 },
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
						Position = Vector( 43.7, 30.5, 49.8 ),
						Angles = Angle( 0, -90, 0 ),
					},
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
						Position = Vector( -34.5, 28, 58 ),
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
				Option = "Soundoff nErgy 400",
				Components = {
					{
						Name = "@siren_speaker",
						Component = "siren_prototype",
						Model = "models/gandhi/props/100j.mdl",
						Position = Vector( 10, 110.5, 18 ),
						Angles = Angle( 0, 82, 0 ),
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
					{ BodyGroup = "badge", Value = 2 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 6.5, 12, 45 ),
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
						Position = Vector( 8.5, 23.3, 63 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 10.8, 32 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.33,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 2, 29 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, -2, 4 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 0, 4.5 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/supermighty/photon/2015_charger_window_bars.mdl",
						Position = Vector( 0, -37, 58.5 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30, 73.9 ),
						Angles = Angle( 0, 0, 2.7 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -5, -40, 73.1 ),
						Angles = Angle( -1, 0, 5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 5, -40, 73.1 ),
						Angles = Angle( 1, 0, 5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -107, 56.2 ),
						Angles = Angle( -4.5, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -126.7, 30 ),
						Angles = Angle( -10, -90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 118.2, 23 ),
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
				Option = "AWD Steelies",
				BodyGroups = {
					{ BodyGroup = "wheels_front", Value = 3 },
					{ BodyGroup = "wheels_rear", Value = 3 },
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