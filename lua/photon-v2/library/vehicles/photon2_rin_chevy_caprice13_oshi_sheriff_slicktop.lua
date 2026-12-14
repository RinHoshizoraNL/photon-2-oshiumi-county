if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2013 Chevrolet Caprice OCSO Slicktop"
VEHICLE.Vehicle		= "13caprice_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

local trimringx		= 3

VEHICLE.SubMaterials = {
	[15] = "photon/common/blank"
}

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Highway Patrol",
				SubMaterials = {
					{ Id = 13, Material = "rin/oshiumi_sheriff/caprice13/highway_slick" }
				},
			},
		}
	},
	{
		Category = "Standard",
		Options = {
			{
				Option = "Standard",
				Components = {
					{
						Component = "photon_standard_chevcap13",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[W] 12 13",
									[2] = "[R] 18 19",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
								}
							}
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									HighBeams = "WIGWAG",
									RearFlashersOCSO = "STAGE3"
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
						Component = "photon_sos_intersector_surf",
						Position = Vector( -28.3, 93.5, 29.55 ),
						Angles = Angle( 5, 35, 0 ),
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
						Position = Vector( 28.3, 93.5, 29.55 ),
						Angles = Angle( -5, -35, 0 ),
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
						Position = Vector( 0, 11, 62 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.1,
						Options = {
							Width = 3.5,
							Angle = 10
						},
						Segments = {
							Main = {
								Sequences = {
									STAGE2 = { 2,2,2,2,3,3,3,3 },
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Main = "STAGE2",
								}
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
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@grille_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -12, 100, 33 ),
						Angles = Angle( 0, 98, 0.5 ),
						Scale = 1,
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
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
						Inherit = "@grille_mpower",
						Position = Vector( 12, 100, 33 ),
						Angles = Angle( 0, 82, -0.5 ),
					},
				},
			}
		}
	},
	{
		Category = "Side Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Inherit = "@grille_mpower",
						Position = Vector( 40.5, 47, 37.7 ),
						Angles = Angle( -12, 3, -4 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( -40.5, 47, 37.7 ),
						Angles = Angle( -12, 177, 4 ),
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
						Position = Vector( -35.5, -52.7, 50.4 ),
						Angles = Angle( -13, 181.5, 3 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Light = "SLOW:180"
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
						Position = Vector( 35.5, -52.7, 50.4 ),
						Angles = Angle( -13, -1.5, -3 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {
									Light = "SLOW:180"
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
		Category = "Rear Deck Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@deck_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -19, -79.5, 55 ),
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
						Position = Vector( 19, -79.5, 55 ),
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
						Position = Vector( -13, -79.5, 55 ),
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
						Position = Vector( 13, -79.5, 55 ),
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
						Component = "photon_sos_mptc_x8",
						Position = Vector( 0, -79.5, 53.5 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {},
							},
							["Emergency.ParkedWarning"] = {
								["MODE3"] = {},
							},
							["Emergency.NightParkedWarning"] = {
								["MODE3"] = {},
							},
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					}
				},
				Props = {
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -18.5, -78.5, 53.5 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 18.5, -78.5, 53.5 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -13, -79.5, 55 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 13, -79.5, 55 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -19, -79.5, 55 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 19, -79.5, 55 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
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
						Position = Vector( -32, 27, 53 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[7] = "sentry/shared/env_cubemap_model"
						}
					},
				}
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
						Position = Vector( 0, 99, 30 ),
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
						Position = Vector( 7, 13, 40 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 0.9,
						Options = {
							Pole = 0,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/win7",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_sos_observe",
						Position = Vector( 0, -7, 64.3),
						Angles = Angle( 2, 90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE
					}
				},
				Props = {
					{
						Model = "models/schmal/chevcap13_windows.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						SubMaterials = {
							[0] = "schmal/chevcap13/police_modulate"
						}
					},
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 17.5, 57.1 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 8, 27 ),
						Angles = Angle( 185, 270, 0 ),
						Scale = 0.34,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0.1, 2, 27 ),
						Angles = Angle( 5, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 1, 1, 1 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -35, 68.7 ),
						Angles = Angle( 0, 0, 4.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -28.5, -105, 51 ),
						Angles = Angle( -4.5, 0, 3.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 28.5, -105, 51 ),
						Angles = Angle( 4.5, 0, 3.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -102, 52.5 ),
						Angles = Angle( -2.5, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/gandhi/props/nypd.mdl",
						Position = Vector( 0, 107, 22.3),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
				}
			}
		}
	},
	{
		Category = "License Plates",
		Options = {
			{
				Option = "2013",
				Props = {
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 109.9, 18.9 ),
						Angles = Angle( -0.7, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						},
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -120.5, 26 ),
						Angles = Angle( -2, -90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						}
					}
				},
			},
		}
	},
	{
		Category = "Wheels",
		Options = {
			{
				Option = "Steelies (Trim Rings)",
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
				BodyGroups = {
					{ BodyGroup = "hubcaps", Value = 0 },
				}
			},
		}
	},
}