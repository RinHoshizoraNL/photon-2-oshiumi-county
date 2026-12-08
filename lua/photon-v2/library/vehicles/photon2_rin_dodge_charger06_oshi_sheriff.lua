if (Photon2.ReloadVehicleFile()) then return end --rin
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2006 Dodge Charger OCSO"
VEHICLE.Vehicle		= "06charger_sgm"
VEHICLE.Category 	= "Photon 2: Oshiumi County Sheriff"
VEHICLE.Author		= "Rin Hoshizora"

local sequence = Photon2.SequenceBuilder.New

VEHICLE.Equipment = {
	{
		Category = "Livery",
		Options = {
			{
				Option = "Patrol",
				Props = {
					{
						Model = "models/lilranbay/vehicle_hulls/sgm_charger06_notrim.mdl",
						Position = Vector( 0, 0, 0),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/charger06/patrol",
						}
					},
					{
						Name = "@front_plate",
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, 125, 17.3 ),
						Angles = Angle( 0, 90, 0 ),
						Scale = 0.97,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_credit",
						}
					}
				}
			},
			{
				Option = "Highway Patrol",
				Props = {
					{
						Model = "models/lilranbay/vehicle_hulls/sgm_charger06_notrim.mdl",
						Position = Vector( 0, 0, 0),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/charger06/highway",
						}
					},
					{
						Inherit = "@front_plate",
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_chase",
						}
					},
					{
						Model = "models/gandhi/props/nypd.mdl",
						Position = Vector( 0, 121, 20.7),
						Angles = Angle( 0, 270, 0 ),
						Scale = Vector( 1, 1.1, 1.3),
						Color = Color(0, 0, 0),
					},
				}
			},
			{
				Option = "Supervisor",
				Props = {
					{
						Model = "models/lilranbay/vehicle_hulls/sgm_charger06_notrim.mdl",
						Position = Vector( 0, 0, 0),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/charger06/supervisor",
						}
					},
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
				Props = {
					{
						Model = "models/lilranbay/vehicle_hulls/sgm_charger06_notrim.mdl",
						Position = Vector( 0, 0, 0),
						Angles = Angle( 0, 90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/charger06/command",
						}
					},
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
						Component = "lr_photon_standard_charger06",
						Segments = {
							["Headlight_flashers"] = {
								Frames = {
									[1] = "1",
									[2] = "2",
									[3] = "[PASS] 1 2"
								},
								Sequences = {
									STAGE3 = sequence():Alternate(1,2,8),
									CUT = { 3 }
								}
							},
							["reverse_flashers_OCSO"] = {
								Off = "OFF",
								Frames = {
									[1] = "14:W 15:W",
									[2] = "[PASS] 14 15"
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 0, 1 ):SetTiming( 1/20 ),
									CUT = { 2 }
								}
							},
							["tail_flashers_OCSO"] = {
								Off = "OFF",
								Frames = {
									[1] = "10:R 11:R 12:R 13:R",
									[2] = "[PASS] 10 11 12 13"
								},
								Sequences = {
									STAGE3 = sequence():QuadFlash( 1, 0 ):SetTiming( 1/20 ),
									CUT = { 2 }
								}
							}
						},
						Inputs = {
							["Emergency.Warning"] = {
								["MODE3"] = { 
									Headlight_flashers = "STAGE3",
									reverse_flashers_OCSO = "STAGE3",
									tail_flashers_OCSO = "STAGE3"
								}
							},
							["Emergency.Cut"] = {
								["FRONT"] = { Headlight_flashers = "CUT" },
								["REAR"] = { reverse_flashers_OCSO = "CUT",
							                 tail_flashers_OCSO = "CUT" }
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
						Position = Vector( -32.7, 109, 28.3 ),
						Angles = Angle( 2, 27, 0 ),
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
						Position = Vector( 32.7, 109, 28.3 ),
						Angles = Angle( -2, -27, 0 ),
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
		Category = "Lightbar",
		Options = {
			{
				Option = "Federal Signal Vision SL",
				Components = {
					{
						Component = "lr_photon_fedsig_vision_oshi",
						Position = Vector( 0, -8, 67.4 ),
						Angles = Angle( 0, 180, 0 ),
						Scale = 1.05,
						BodyGroups = {
							["center_pod"] = 1,
							["inner_pod"] = 1,
							["middle_pod"] = 1,
							["outer_pod"] = 1,
							["decal"] = 1,
						},
						Bones = {
							["mount_l"] =	{ Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), 1 },
							["mount_r"] =	{ Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), 1 },
							["strap_l"] =	{ Vector( 0, 3.9, -0.6 ), Angle( -1, 0, -24 ), 1 },
							["strap_r"] =	{ Vector( 0, -3.9, -0.6 ), Angle( -1, 0, 24 ), 1 },
						},
						Segments = {
							SignalMaster = {
								Sequences = {
									SIGLEFT06 = sequence():Alternate(24,0,10),
			                        SIGRIGHT06 = sequence():Alternate(25,0,10),
			                        HAZARD06 = sequence():Alternate(26,0,10),
								}
							},
						},
						Inputs = {
							["Vehicle.Signal"] = {
								["LEFT"] = { 
									SignalMaster = "SIGLEFT06",
								},
								["RIGHT"] = { 
									SignalMaster = "SIGRIGHT06",
								},
								["HAZARD"] = { 
									SignalMaster = "HAZARD06",
								},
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
				Option = "Whelen Ion",
				Components = {
					{
						Name = "@grille_ion",
						Component = "photon_whe_ion_surface_bracket",
						Position = Vector( 10, 113, 31.5  ),
						Angles = Angle( 180, -11, 0 ),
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
						Position = Vector( -10, 113, 31.5  ),
						Angles = Angle( 180, 11, 0 ),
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
		Category = "Rear Deck Lights",
		Options = {
			{
				Option = "Federal Signal Cudas",
				Components = {
					{
						Component = "photon_fedsig_cuda_oshi",
						Position = Vector( -15, -77, 54.1  ),
						Angles = Angle( 0, 180, -3 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Component = "photon_fedsig_cuda_oshi",
						Position = Vector( 15, -77, 54.1  ),
						Angles = Angle( 0, 180, -3 ),
						Scale = 1.1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				}
			},
		}
	},
	{
		Category = "Spotlight",
		Options = {
			{
				Option = "Pillar Spotlight",
				Components = {
					{
						Component = "photon_par46_left",
						Position = Vector( -36, 35, 52 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						SubMaterials = {
							[5] = "sentry/shared/env_cubemap_model"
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
				Option = "Federal Signal Smart Siren",
				Components = {
					{
						Name = "@siren_speaker",
						Component = "siren_prototype",
						Model = "models/gandhi/props/es100.mdl",
						Position = Vector( 10, 111, 25 ),
						Angles = Angle( 0, 79, 0 ),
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
				Components = {
					{
						Component = "photon_pan_toughbookcf30",
						Position = Vector( 6.5, 17, 40 ),
						Angles = Angle( 0, 31, 0 ),
						Scale = 0.9,
						Options = {
							Pole = 0,
							Base = -60,
							Screen = "rin/oshiumi_sheriff/props/touchbook/winxp",
						},
						RenderGroup = RENDERGROUP_OPAQUE,
					},
				},
				SubMaterials = {
					{ Id = 3, Material = "photon/common/blank" },
				},
				Props = {
					{
						Model = "models/supermighty/photon/dashcam.mdl",
						Position = Vector( 8.5, 27.9, 60.1 ),
						Angles = Angle( 0, 270, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
                    {
						Model = "models/gandhi/props/vision.mdl",
						Position = Vector( 0, 8, 25 ),
						Angles = Angle( 20, 270, 0 ),
						Scale = 0.8,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/gandhi/props/radio.mdl",
						Position = Vector( 0, 16.9, 28 ),
						Angles = Angle( 200, 270, 0 ),
						Scale = 0.33,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/procopper_cvpi.mdl",
						Position = Vector( 0, 4, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/sentry/props/setina_partition_cvpi.mdl",
						Position = Vector( 0, 1.5, 0 ),
						Angles = Angle( 0, 0, 0 ),
						Scale = 1,
						RenderGroup = RENDERGROUP_OPAQUE,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 0, -30, 69.15 ),
						Angles = Angle( 0, 0, 3.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( -5, -40, 68.3 ),
						Angles = Angle( -1.5, 0, 4.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_lojack.mdl",
						Position = Vector( 5, -40, 68.3 ),
						Angles = Angle( 1.5, 0, 4.5 ),
						Scale = 1,
					},
					{
						Model = "models/schmal/antenna_pod_navigator.mdl",
						Position = Vector( 0, -102, 52 ),
						Angles = Angle( -5.8, 90, 0 ),
						Scale = 1,
						Color = Color(0, 0, 0),
					},
					{
						Model = "models/xenosprops/na_plate/na_plate_gov.mdl",
						Position = Vector( 0, -120.9, 25.3 ),
						Angles = Angle( -10, -90, 0 ),
						Scale = 1,
						SubMaterials = {
							[1] = "rin/oshiumi_sheriff/props/plates/plate_sheriff",
						},
					},
					{
						Model = "models/supermighty/photon/front_holder.mdl",
						Position = Vector( 0, 124.3, 17.3 ),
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
				Option = "Steelies",
				BodyGroups = {
					{ BodyGroup = "wheels_front", Value = 0 },
					{ BodyGroup = "wheels_rear", Value = 0 },
				},
			},
		}
	},
}