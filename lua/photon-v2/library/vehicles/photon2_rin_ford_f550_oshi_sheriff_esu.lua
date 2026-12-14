if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2014 Ford F550 OCSO ESU"
VEHICLE.Vehicle		= "f550_rescue_sm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "ESU",
				SubMaterials = {
					{ Id = 2, Material = "rin/oshiumi_sheriff/f550/esu" }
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
						Component = "photon_standard_2014f550_oshi",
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
						Position = Vector( 0, 28.4, 94.6 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 0.991,
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
							},
							["Emergency.Directional"] = {
								["LEFT"] = {},
								["RIGHT"] = {},
								["CENOUT"] = {},
							},
							["Vehicle.Signal"] = {
								["LEFT"] = {},
								["RIGHT"] = {},
								["HAZARD"] = {},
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
		Category = "Pushbar Lights",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Name = "@grille_mpower",
						Component = "photon_sos_mpf4x2",
						Position = Vector( -11.5, 162, 58.8 ),
						Angles = Angle( 0, 90, 0 ),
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
						Position = Vector( 12, 162, 58.8 ),
						Angles = Angle( 0, 90, 0 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( -37, 158, 37.2 ),
						Angles = Angle( 0, 125, 0 ),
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
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 37, 158, 37.2 ),
						Angles = Angle( 0, 55, 0 ),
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
					},
				},
				Props = {
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -11.5, 162, 59.7 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 12, 162, 59.7 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -37, 158, 37.2 ),
						Angles = Angle( 0, 125, 0 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 37, 158, 37.2 ),
						Angles = Angle( 0, 55, 0 ),
						Scale = 1,
					},
				}
			}
		}
	},
	{
		Category = "Left Lights",
		Options = {
			{
				Option = "Whelen 900 LED",
				Components = {
					{
						Name = "@whelen_900",
						Component = "creeper_whelen_900_led",
						Position = Vector( -55.5, -42.5, 94 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						Segments = {
							LightOCSO = {
								Frames = {
									[1] = "1:R 3:R"
								},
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
									LightOCSO = "SLOW"
								},
								["MODE3"] = {
									LightOCSO = "STAGE3"
								}
							},
						},
					},
					{
						Inherit = "@whelen_900",
						Position = Vector( -55.5, -144, 94 ),
						Angles = Angle( 0, 90, 0 ),
						Phase = 180,
					},
				}
			}
		}
	},
	{
		Category = "Right Lights",
		Options = {
			{
				Option = "Whelen 900 LED",
				Components = {
					{
						Inherit = "@whelen_900",
						Position = Vector( 55.5, -42.5, 94 ),
						Angles = Angle( 0, 270, 0 ),
					},
					{
						Inherit = "@whelen_900",
						Position = Vector( 55.5, -144, 94 ),
						Angles = Angle( 0, 270, 0 ),
						Phase = 180,
					},
				}
			}
		}
	},
	{
		Category = "Rear Lights",
		Options = {
			{
				Option = "Whelen 900 LED",
				Components = {
					{
						Name = "@rear_900",
						Component = "creeper_whelen_900_led",
						Position = Vector( 0, -167.7, 95.5 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
						Segments = {
							LightOCSO = {
								Frames = {
									[1] = "1:R 3:R",
									[2] = "1:B 3:B"
								},
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
									["STAGE3B"] = sequence():QuadFlash( 2, 0 ):SetTiming( 1/20 ),
									["SLOW"] = { 1,1,1,1,0,0,0,0 },
									["SLOWB"] = { 2,2,2,2,0,0,0,0 },
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									LightOCSO = "SLOW"
								},
								["MODE2"] = {
									LightOCSO = "SLOW"
								},
								["MODE3"] = {
									LightOCSO = "STAGE3"
								}
							},
						},
					},
					{
						Inherit = "@rear_900",
						Position = Vector( -37, -167.7, 95.5 ),
						Angles = Angle( 0, 180, 0 ),
						Phase = 180,
					},
					{
						Inherit = "@rear_900",
						Position = Vector( 37, -167.7, 95.5 ),
						Angles = Angle( 0, 180, 0 ),
						Phase = 180,
					},
					{
						Inherit = "@rear_900",
						Position = Vector( -39, -167.7, 75 ),
						Angles = Angle( 0, 180, 0 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									LightOCSO = "SLOWB"
								},
								["MODE2"] = {
									LightOCSO = "SLOWB"
								},
								["MODE3"] = {
									LightOCSO = "STAGE3B"
								}
							},
						},
					},
					{
						Inherit = "@rear_900",
						Position = Vector( 39, -167.7, 75 ),
						Angles = Angle( 0, 180, 0 ),
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {
									LightOCSO = "SLOWB"
								},
								["MODE2"] = {
									LightOCSO = "SLOWB"
								},
								["MODE3"] = {
									LightOCSO = "STAGE3B"
								}
							},
						},
					},
				}
			}
		}
	},
	{
		Category = "Traffic Advisor",
		Options = {
			{
				Option = "Soundoff mPower",
				Components = {
					{
						Component = "photon_sos_mptc_x8",
						Position = Vector( 0, -166, 105.2 ),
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
						Position = Vector( -16, -165, 105.1 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 16, -165, 105.1 ),
						Angles = Angle( 0, -90, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			}
		}
	},
	{
		Category = "Spotlights",
		Options = {
			{
				Option = "Spotlights",
				Components = {
					{
						Component = "photon_par46_left",
						Position = Vector( -39.5, 76, 74 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[5] = "sentry/shared/env_cubemap_model"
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
						Position = Vector( 24.2, 160, 26.9 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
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
		Category = "Left Scene Lights",
		Options = {
			{
				Option = "Left Scene Lights",
				Components = {
					{
						Component = "samm_illum_bar",
						Position = Vector( -56.75, -42, 100 ),
						Angles = Angle( 0, 90, -10 ),
						Scale = 1,
						Inputs = {
							["Emergency.SceneRight"] = {
								["ON"] = {}
							},
							["Emergency.SceneForward"] = {
								["ON"] = {}
							},
						}
					},
					{
						Component = "samm_illum_bar",
						Position = Vector( -56.75, -92, 100 ),
						Angles = Angle( 0, 90, -10 ),
						Scale = 1,
						Inputs = {
							["Emergency.SceneRight"] = {
								["ON"] = {}
							},
							["Emergency.SceneForward"] = {
								["ON"] = {}
							},
						}
					},
					{
						Component = "samm_illum_bar",
						Position = Vector( -56.75, -143, 100 ),
						Angles = Angle( 0, 90, -10 ),
						Scale = 1,
						Inputs = {
							["Emergency.SceneRight"] = {
								["ON"] = {}
							},
							["Emergency.SceneForward"] = {
								["ON"] = {}
							},
						}
					},
				}
			},
		}
	},
	{
		Category = "Right Scene Lights",
		Options = {
			{
				Option = "Right Scene Lights",
				Components = {
					{
						Component = "samm_illum_bar",
						Position = Vector( 56.75, -42, 100 ),
						Angles = Angle( 0, -90, -10 ),
						Scale = 1,
						Inputs = {
							["Emergency.SceneLeft"] = {
								["ON"] = {}
							},
							["Emergency.SceneForward"] = {
								["ON"] = {}
							},
						}
					},
					{
						Component = "samm_illum_bar",
						Position = Vector( 56.75, -92, 100 ),
						Angles = Angle( 0, -90, -10 ),
						Scale = 1,
						Inputs = {
							["Emergency.SceneLeft"] = {
								["ON"] = {}
							},
							["Emergency.SceneForward"] = {
								["ON"] = {}
							},
						}
					},
					{
						Component = "samm_illum_bar",
						Position = Vector( 56.75, -143, 100 ),
						Angles = Angle( 0, -90, -10 ),
						Scale = 1,
						Inputs = {
							["Emergency.SceneLeft"] = {
								["ON"] = {}
							},
							["Emergency.SceneForward"] = {
								["ON"] = {}
							},
						}
					},
				}
			},
		}
	},
	{
		Category = "Tail Lights",
		Options = {
			{
				Option = "Tail Lights",
				Components = {
					{
						Name = "@tail",
						Component = "creeper_whelen_600_btt",
						Position = Vector( -39, -167.7, 55 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
					},
					{
						Inherit = "@tail",
						Position = Vector( 39, -167.7, 55 ),
						Angles = Angle( 0, 180, 0 ),
					},
					{
						Name = "@reverse",
						Component = "creeper_whelen_600_rev",
						Position = Vector( -39, -167.7, 41 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
					},
					{
						Inherit = "@reverse",
						Position = Vector( 39, -167.7, 41 ),
						Angles = Angle( 0, 180, 0 ),
					},
					{
						Component = "creeper_whelen_600_turn_left",
						Position = Vector( -39, -167.7, 48 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
						Inputs = {
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									Signal = "SIGNAL:ARROW_FAST",
								},
								["HAZARD"] = { 
									Signal = "SIGNAL:ARROW_FAST",
								},
							},
						},
					},
					{
						Component = "creeper_whelen_600_turn_right",
						Position = Vector( 39, -167.7, 48 ),
						Angles = Angle( 180, 180, 0 ),
						Scale = 1,
						Inputs = {
							["Vehicle.Signal"] = {
								["RIGHT"] = { 
									Signal = "SIGNAL:ARROW_FAST",
								},
								["HAZARD"] = { 
									Signal = "SIGNAL:ARROW_FAST",
								},
							},
						},
					},
				}
			},
		}
	},
	{
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				BodyGroups = {
					{ BodyGroup = "grille", Value = 0 },
					{ BodyGroup = "bumper", Value = 0 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 5, 52, 58.5 ),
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
						Position = Vector( 8.5, 70, 83 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 79.2, 68.5 ),
						Angles = Angle( 65, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/supermighty/props/nypd_esu_bumper.mdl",
						Position = Vector( 0.3, 155, 28),
						Angles = Angle( 0, 270, 0 ),
						Scale = Vector( 0.8, 0.97, 0.9),
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/anemolis/pressluft_horn/hornset1.mdl",
						Position = Vector( 0, -27, 107.5),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_vhf_1.mdl",
						Position = Vector( 50.2, 146, 33.2),
						Angles = Angle( 0, 20, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_vhf_1.mdl",
						Position = Vector( -50.2, 146, 33.2),
						Angles = Angle( 0, 20, 0 ),
						Scale = 1,
					},
					{
						Model = "models/gandhi/props/100j.mdl",
						Position = Vector( -24.4, 160, 26.9 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, 15, 92.15 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -12.5, -5, 92.15 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 12.5, -5, 92.15 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -167.8, 31 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 25.4, 162.95, 56.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.99,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						},
					},
				}
			}
		}
	},
}
