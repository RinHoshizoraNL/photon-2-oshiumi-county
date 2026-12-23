if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2018 Ford F150 OCSO Unmarked"
VEHICLE.Vehicle		= "smfordresponder"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Paint",
		Options = {
            {
				Option = "Stone Gray Metallic",
				Properties = {
					Skin = 0,
					Color = Color(97, 93, 81)
				}
			},
			{
				Option = "Guard Metallic",
				Properties = {
					Skin = 0,
					Color = Color(47, 54, 52)
				}
			},
			{
				Option = "Magnetic Metallic",
				Properties = {
					Skin = 0,
					Color = Color(59, 64, 65)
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
				Option = "Magma Red Metallic",
				Properties = {
					Skin = 0,
					Color = Color(54, 7, 6)
				}
			},
			{
				Option = "Race Red",
				Properties = {
					Skin = 4,
					Color = Color(206, 0, 0)
				}
			},
			{
				Option = "Lightning Blue Metallic",
				Properties = {
					Skin = 0,
					Color = Color(7, 35, 108)
				}
			},
			{
				Option = "Blue Jeans Metallic",
				Properties = {
					Skin = 0,
					Color = Color(4, 18, 53)
				}
			},
			{
				Option = "White Gold Metallic",
				Properties = {
					Skin = 0,
					Color = Color(180, 175, 161)
				}
			},
			{
				Option = "Oxford White",
				Properties = {
					Skin = 4,
					Color = Color(255, 255, 255)
				}
			},
			{
				Option = "Shadow Black",
				Properties = {
					Skin = 4,
					Color = Color(0, 0, 0)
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
						Component = "photon_standard_smf15018",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[R] 9 10",
									[2] = "[B] 11 12",
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
								}
							},
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE1"] = {},
								["MODE2"] = {},
								["MODE3"] = {
									["WIGWAG"] = "ALT",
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
		Category = "Visor Light",
		Options = {
			{
				Option = "Spectralux ILS",
				Components = {
					{
						Component = "photon_fedsig_ils_oshi",
						Position = Vector( 0, 43, 84 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.1,
						Options = {
							Width = 7,
							Angle = 12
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
						Position = Vector( -12, 128.5, 39 ),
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
						Position = Vector( 12, 128.5, 39 ),
						Angles = Angle( 0, 82, 0 ),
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
						Position = Vector( -29.8, 124.9, 28.95 ),
						Angles = Angle( 0, 170, 0 ),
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
						Position = Vector( 29.8, 124.9, 28.95 ),
						Angles = Angle( 0, 10, 0 ),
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
						Position = Vector( -46.2, 56.5, 57.7 ),
						Angles = Angle( 1, 90, 0 ),
						Scale = 1,
						Bones = {
							["mount"] = { Vector(0, 2, 4), Angle(0, 0, 0), 1 },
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
						Position = Vector( 46.2, 56.5, 57.7 ),
						Angles = Angle( -1, -90, 0 ),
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
						Position = Vector( -19, -40, 83 ),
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
						Position = Vector( 19, -40, 83 ),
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
						Position = Vector( -13, -40, 83 ),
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
						Position = Vector( 13, -40, 83 ),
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
						Position = Vector( 0, -40, 84.5 ),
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
						Position = Vector( -19, -40, 83 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 19, -40, 83 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -13, -40, 83 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 13, -40, 83 ),
						Angles = Angle( 0, -90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( -15, -38.9, 84.8 ),
						Angles = Angle( 0, 90, 180 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 15, -38.9, 84.8 ),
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
						Position = Vector( 0, 125, 38 ),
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
		Category = "Police Equipment",
		Options = {
			{
				Option = "Police Equipment",
				SubMaterials = {
					{ Id = 23, Material = "photon/common/blank" },
				},
				BodyGroups = {
					{ BodyGroup = "wheels", Value = 1 },
					{ BodyGroup = "grille", Value = 2 },
					{ BodyGroup = "front bumper", Value = 5 },
					{ BodyGroup = "rear bumper", Value = 2 },
					{ BodyGroup = "mirrors", Value = 0 },
					{ BodyGroup = "responder badge", Value = 0 },
					{ BodyGroup = "bed", Value = 0 },
					{ BodyGroup = "partition", Value = 1 },
					{ BodyGroup = "center console", Value = 0 },
					{ BodyGroup = "towbar", Value = 1 },
					{ BodyGroup = "pushbar", Value = 0 },
				},
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 8.5, 38, 60 ),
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
						Position = Vector( 0, 28, 46.2 ),
						Angles = Angle( 32, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE
					}
				},
				Props = {
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 134, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1
					},
					{
						Model = "models/anemolis/props/antennas/anemolis_antenna7.mdl",
						Position = Vector( 0, -20, 93.2 ),
						Angles = Angle( 1, 90, 0 ),
						Scale = 0.95,
					},
					{
						Model = "models/schmal/smf15018_glass.mdl",
						Position = Vector( 0, 0, 0 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
					},
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 10, 46.7, 81 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 32.1, 48.3 ),
						Angles = Angle( 212, 270, 0 ),
						Scale = 0.37,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/sosnergy.mdl",
						Position = Vector( 0, 28, 46.2 ),
						Angles = Angle( 32, 270, 0 ),
						Scale = 0.9,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			}
		}
	},
	{
		Category = "License Plates",
		Options = {
			{
				Option = "2018",
				Props = {
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -131.2, 34 ),
						Angles = Angle( 0, 270, 00 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						},
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 134.7, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_2",
						}
					}
				},
			},
			{
				Option = "2020",
				Props = {
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -131.2, 34 ),
						Angles = Angle( 0, 270, 00 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_3",
						},
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 134.7, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_civ_3",
						}
					}
				},
			},
		}
	},
	{
		Category = "Bed",
		Options = {
			{
				Option = "Cover",
				Props = {
					{
						Model = "models/schmal/f150xl_bedcover_generic.mdl",
						Position = Vector( 0, -86.5, 66.3 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
					},
				},
			},
			{
				Option = "Toolbox",
				Props = {
					{
						Model = "models/anemolis/props/anemolis_f150toolbox.mdl",
						Position = Vector( 0, -55.5, 67.65 ),
						Angles = Angle( -1, -90, 0 ),
						Scale = 1
					},
				},
			},
		}
	},
}