if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2013 Ford Explorer OCSO Unmarked"
VEHICLE.Vehicle		= "13fpiu_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Paint",
		Options = {
            {
				Option = "Ruby Red Metallic",
				Properties = {
					Skin = 0,
					Color = Color(70, 0, 0)
				}
			},
			{
				Option = "Kodiak Brown Metallic",
				Properties = {
					Skin = 0,
					Color = Color(24, 7, 5)
				}
			},
			{
				Option = "Ginger Ale Metallic",
				Properties = {
					Skin = 0,
					Color = Color(78, 85, 62)
				}
			},
			{
				Option = "Green Gem Metallic",
				Properties = {
					Skin = 0,
					Color = Color(0, 22, 12)
				}
			},
			{
				Option = "Deep Impact Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(0, 10, 41)
				}
			},
			{
				Option = "Sterling Gray Metallic",
				Properties = {
					Skin = 0,
					Color = Color(68, 68, 68)
				}
			},
			{
				Option = "Ingot Silver Metallic",
				Properties = {
					Skin = 0,
					Color = Color(153, 153, 153)
				}
			},
			{
				Option = "Tuxedo Black Metallic",
				Properties = {
					Skin = 0,
					Color = Color(0, 0, 0)
				}
			},
			{
				Option = "Oxford White",
				Properties = {
					Skin = 0,
					Color = Color(255, 255, 255)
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
		Category = "Visor Light",
		Options = {
			{
				Option = "Spectralux ILS",
				Components = {
					{
						Component = "photon_fedsig_ils_oshi",
						Position = Vector( 0, 27, 71 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.1,
						Options = {
							Width = 7,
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
						Position = Vector( -15, 114, 29.3 ),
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
						Position = Vector( 15, 114, 29.3 ),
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
		Category = "Rear Deck Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@deck_mpower",
						Component = "photon_sos_mpf4",
						Position = Vector( -19, -106, 69.5 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						Segments = {
							Light = {
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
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
						Position = Vector( 19, -106, 69.5 ),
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
						Position = Vector( -13, -106, 69.5 ),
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
						Position = Vector( 13, -106, 69.5 ),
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
						Position = Vector( 0, -106, 71 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 0.95,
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
						Position = Vector( -19, -106, 69.5 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 19, -106, 69.5 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -13, -106, 69.5 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 13, -106, 69.5 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -15, -104.9, 71.7 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 15, -104.9, 71.7 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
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
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				BodyGroups = {
					{ BodyGroup = "Badge_flex", Value = 1 },
					{ BodyGroup = "Badge", Value = 1 },
					{ BodyGroup = "Partition", Value = 1 },
					{ BodyGroup = "Grille", Value = 1 },
					{ BodyGroup = "Turnsig", Value = 1 },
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
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -80, 80.4 ),
						Angles = Angle( -3, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/schmal/sgm_fpiu13_glass.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, -90, 0 ),
						SubMaterials = {
							[2] = "rin/oshiumi_sheriff/explorer13/ocso_glass_uc"
						}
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
						Position = Vector( 0, 121, 23.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.04,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						},
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -123.7, 45 ),
						Angles = Angle( -8, 270, 00 ),
						Scale = 1.02,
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
				Option = "Hubcaps",
				BodyGroups = {
					{ BodyGroup = "hubcaps", Value = 1 },
				},
			},
		}
	},
}