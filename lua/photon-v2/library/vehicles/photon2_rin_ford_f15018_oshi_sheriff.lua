if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2018 Ford F150 OCSO"
VEHICLE.Vehicle		= "smfordresponder"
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
					{ Id = 29, Material = "rin/oshiumi_sheriff/f150/patrol" }
				},
			},
			{
				Option = "Marine Unit",
				SubMaterials = {
					{ Id = 29, Material = "rin/oshiumi_sheriff/f150/marine" }
				},
			},
			{
				Option = "Supervisor",
				SubMaterials = {
					{ Id = 29, Material = "rin/oshiumi_sheriff/f150/supervisor" }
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
						Component = "photon_standard_smf15018",
						Segments = {
							["RearFlashersOCSO"] = {
								Frames = {
									[1] = "[R] 9 10",
									[2] = "[W] 11 12",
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
		Category = "Lightbar",
		Options = {
			{
				Option = "Soundoff nForce",
				Components = {
					{
						Component = "photon_sos_nforce_54_oshi",
						Position = Vector( 0, -47.7, 95.3 ),
						Angles = Angle( 0, 0, -0 ),
						Scale = 1,
						BodyGroups = { 
							["feet"] = 1,
						},
						Segments = {
							Signal = {
								Sequences = {
									SIGLEFT18 = sequence():Alternate(2,0,10),
			                        SIGRIGHT18 = sequence():Alternate(3,0,10),
			                        HAZARD18 = sequence():Alternate(1,0,10),
								}
							},
						},
						Inputs = {
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									Signal = "SIGLEFT18",
								},
								["RIGHT"] = { 
									Signal = "SIGRIGHT18",
								},
								["HAZARD"] = { 
									Signal = "HAZARD18",
								},
							},
							["Emergency.SceneForward"] = {
								["ON"] = {},
								["FLOOD"] = {}
							},
							["Emergency.SceneLeft"] = {
								["ON"] = {},
							},
							["Emergency.SceneRight"] = {
								["ON"] = {},
							},
						},
					},
				},
				Props = {
					{
						Model = "models/supermighty/props/backrack_lightbarmount.mdl",
						Position = Vector( -22, -47.7, 92 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.05,
					},
					{
						Model = "models/supermighty/props/backrack_lightbarmount.mdl",
						Position = Vector( 22, -47.7, 92 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1.05,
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
						Component = "photon_sos_mpf4",
						Position = Vector( -12, 138, 39.5 ),
						Angles = Angle( 0, 90, 0 ),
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
						Position = Vector( 12, 138, 39.5 ),
						Angles = Angle( 0, 90, 0 ),
					},
					{
						Inherit = "@grille_mpower",
						Position = Vector( 20.6, 138, 41.5 ),
						Angles = Angle( 0, 0, 0 ),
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
						Position = Vector( -20.6, 138, 41.5 ),
						Angles = Angle( 0, 180, 0 ),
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
						Position = Vector( -12, 138, 39.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
					},
					{
						Model = "models/sentry/props/soundofffascia_lbracket.mdl",
						Position = Vector( 12, 138, 39.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
					},
				}
			}
		}
	},
	{
		Category = "Side Lights",
		Options = {
			{
				Option = "Whelen Tracer",
				Components = {
					{
						Name = "@tracer",
						Component = "photon_whe_tracer6",
						Position = Vector( -46, 19, 18.8 ),
						Angles = Angle( 0.6, 89.5, 0 ),
						Scale = 1,
						Segments = {
							Light = {
								Frames = {
			                    [1] = "[R] 1 4 5 6",
			                    [2] = "[R] 2 3",
			                    },
								Sequences = {
									["STAGE3"] = sequence():QuadFlash( 2, 1 ):SetTiming( 1/20 ),
									["SLOW"] = { 2,2,2,2,1,1,1,1 },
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
						Inherit = "@tracer",
						Position = Vector( 46, 4, 18.9 ),
						Angles = Angle( -0.9, 270, 0 ),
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
						Position = Vector( 0, -129.5, 32.5 ),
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
						},
					}
				},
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
		Category = "Spotlights",
		Options = {
			{
				Option = "Spotlights",
				Components = {
					{
						Component = "photon_golight_2000gt",
						Position = Vector( -11.6, -47.7, 96.3 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
						Inputs = {
							["Emergency.SceneRight"] = {
								["ON"] = {},
							},
						},
					},
					{
						Component = "photon_golight_2000gt",
						Position = Vector( 11.6, -47.7, 96.3 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
						Inputs = {
							["Emergency.SceneLeft"] = {
								["ON"] = {},
							},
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
					{ BodyGroup = "wheels", Value = 2 },
					{ BodyGroup = "grille", Value = 0 },
					{ BodyGroup = "front bumper", Value = 1 },
					{ BodyGroup = "rear bumper", Value = 0 },
					{ BodyGroup = "mirrors", Value = 1 },
					{ BodyGroup = "responder badge", Value = 1 },
					{ BodyGroup = "bed", Value = 3 },
					{ BodyGroup = "partition", Value = 0 },
					{ BodyGroup = "center console", Value = 0 },
					{ BodyGroup = "towbar", Value = 1 },
					{ BodyGroup = "pushbar", Value = 1 },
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
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					}
				},
				Props = {
					{
						Model = "models/supermighty/props/f150_pb8_wraps.mdl",
						Position = Vector( 0, -1.5, 0 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 0.95
					},
					{
						Model = "models/schmal/f150xl_bedcover_generic.mdl",
						Position = Vector( 0, -86.5, 66.3 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1,
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -131.2, 34 ),
						Angles = Angle( 0, 270, 00 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 134, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 134.7, 26.5 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						},
					},
					{
						Model = "models/schmal/antennas/antenna_1.mdl",
						Position = Vector( 0, -2, 91.8 ),
						Angles = Angle( 0, 0, -1 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antennas/antenna_1.mdl",
						Position = Vector( -8.9, -20, 92 ),
						Angles = Angle( -1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antennas/antenna_1.mdl",
						Position = Vector( 8.9, -20, 92 ),
						Angles = Angle( 1, 0, 0 ),
						Scale = 1,
					},
					{
						Model = "models/anemolis/props/antennas/anemolis_antenna6.mdl",
						Position = Vector( 0, 10, 92.5 ),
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
}