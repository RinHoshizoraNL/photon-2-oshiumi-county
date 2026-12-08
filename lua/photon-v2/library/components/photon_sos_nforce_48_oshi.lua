if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent()

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "SGM",
	Code = "Schmal"
}

COMPONENT.Title = [[SoundOff Signal nForce Oshiumi County Sheriff(48")]]
COMPONENT.Category = "Lightbar"
COMPONENT.Model = "models/photon/sentry/nforce.mdl"

COMPONENT.Preview = {
	Position = Vector(),
	Angles = Angle( 0, 90, 0 ),
	Zoom = 1
}

local s = 1.2

COMPONENT.Templates = {
	["2D"] = {
		Main = {
			Shape = PhotonMaterial.GenerateLightQuad("photon/lights/sos_nforce_main_shape.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("photon/lights/sos_nforce_main_detail.png").MaterialName,
			Width = 9.9,
			Height = 9.9,
			Ratio = 2.4,
			Scale = 1.2,
			ForwardVisibilityOffset = -0.1,
			ForwardBloomOffset = 0.5,
			LightMatrix = { Vector(s, 0, 0), Vector(-s, 0, 0),  },
			LightMatrixScaleMultiplier = 1,
		},
		Corner3 = {
			Shape = PhotonMaterial.GenerateLightQuad("photon/lights/sos_nforce_corner3_shape.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("photon/lights/sos_nforce_corner3_detail.png").MaterialName,
			Width = 9.9,
			Height = 9.9,
			Ratio = 1,

			Scale = 1.2,
			ForwardVisibilityOffset = -0.1,
			ForwardBloomOffset = 0.5
		}
	},
	["Projected"] = {
		Illumination = {
			Material = "photon/flashlight/led_linear.png",
			NearZ = 100,
			FOV = 50,
			Brightness = 1.5
		}
	}
}

COMPONENT.StateMap = "[R] 1 2 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 23 24 [B] 21 22 [W] 3 4 25 26"

COMPONENT.Elements = {
	[1] = { "Main", Vector( -3.56, 6.6, -0.2 ), Angle( 0, 0, 0 ) },
	[2] = { "Main", Vector( 3.56, 6.6, -0.2 ), Angle( 0, 0, 0 ) },
	
	[3] = { "Main", Vector( -11.17, 6.6, -0.2 ), Angle( 0, 0, 0 ) },
	[4] = { "Main", Vector( 11.17, 6.6, -0.2 ), Angle( 0, 0, 0 ) },

	[5] = { "Main", Vector( -18.4, 6.6, -0.2 ), Angle( 0, 0, 0 ) },
	[6] = { "Main", Vector( 18.4, 6.6, -0.2 ), Angle( 0, 0, 0 ) },
	
	[7] = { "Corner3", Vector( -23.6, 6.1, -0.2 ), Angle( 0, 16, 0 ) },
	[8] = { "Corner3", Vector( 23.6, 6.1, -0.2 ), Angle( 0, -16, 0 ) },

	[9] = { "Corner3", Vector( -25.98, 4.75, -0.2 ), Angle( 0, 43, 0 ) },
	[10] = { "Corner3", Vector( 25.98, 4.75, -0.2 ), Angle( 0, -43, 0 ) },

	[11] = { "Corner3", Vector( -27.34, 2.43, -0.2 ), Angle( 0, 77, 0 ) },
	[12] = { "Corner3", Vector( 27.34, 2.43, -0.2 ), Angle( 0, -77, 0 ) },

	[13] = { "Corner3", Vector( -27.34, -2.43, -0.2 ), Angle( 0, 180-77, 0 ) },
	[14] = { "Corner3", Vector( 27.34, -2.43, -0.2 ), Angle( 0, 180+77, 0 ) },

	[15] = { "Corner3", Vector( -25.98, -4.75, -0.2 ), Angle( 0, 180-43, 0 ) },
	[16] = { "Corner3", Vector( 25.98, -4.75, -0.2 ), Angle( 0, 180+43, 0 ) },

	[17] = { "Corner3", Vector( -23.6, -6.1, -0.2 ), Angle( 0, 180-16, 0 ) },
	[18] = { "Corner3", Vector( 23.6, -6.1, -0.2 ), Angle( 0, 180+16, 0 ) },

	[19] = { "Main", Vector( -18.4, -6.6, -0.2 ), Angle( 0, 180, 0 ) },
	[20] = { "Main", Vector( 18.4, -6.6, -0.2 ), Angle( 0, 180, 0 ) },

	[21] = { "Main", Vector( -11.17, -6.6, -0.2 ), Angle( 0, 180, 0 ) },
	[22] = { "Main", Vector( 11.17, -6.6, -0.2 ), Angle( 0, 180, 0 ) },

	[23] = { "Main", Vector( -3.56, -6.6, -0.2 ), Angle( 0, 180, 0 ) },
	[24] = { "Main", Vector( 3.56, -6.6, -0.2 ), Angle( 0, 180, 0 ) },

	[25] = { "Corner3", Vector( -27.65, 0, -0.2 ), Angle( 0, 90, 0 ), Width = 7.3 },
	[26] = { "Corner3", Vector( 27.65, 0, -0.2 ), Angle( 0, -90, 0 ), Width = 7.3 },

	[27] = { "Illumination", Vector( 0, 6.6, -0.2 ), Angle( 5, 0, 0 ) },
	[28] = { "Illumination", Vector( 0, 6.6, -0.2 ), Angle( 2, 0, 0 ), FOV = 90, Material = "photon/flashlight/wide.png" },

	[29] = { "Illumination", Vector( -27.65, 0, -0.2 ), Angle( 0, 90, 0 ), FOV = 90 },
	[30] = { "Illumination", Vector( 27.65, 0, -0.2 ), Angle( 5, -90, 0 ), FOV = 90 },
}

local sequence = Photon2.SequenceBuilder.New

COMPONENT.ElementGroups = {

}

COMPONENT.Segments = {
	All = {
		Frames = {
			[1] = "1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26",
			[2] = "13 14 15 16 17 18 19 20",
			[3] = "21 22",
			[4] = "5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20",
			[5] = "1 2 21 22",
		},
		Sequences = {
			["REAR"] = { 2,2,2,2,3,3,3,3 },
			["FULL"] = { 4,4,4,4,5,5,5,5 },
		}
	},
	Front_center = {
		Frames = {
			[1] = "1 2 3 4 5 6",
			[2] = "6",
			[3] = "6 4",
			[4] = "6 4 2",
			[5] = "4 2",
			[6] = "2",
			[7] = "5",
			[8] = "5 3",
			[9] = "5 3 1",
			[10] = "3 1",
			[11] = "1",
		},
		Sequences = {
			["SWEEP"] = sequence():Add( 2,0,2,0,3,0,3,0,4,0,4,0,5,0,5,0,6,0,6,0,0,7,0,7,0,8,0,8,0,9,0,9,0,10,0,10,0,11,0,11,0,0 ):SetTiming( 1/70 ),
		}
	},
	Rear_center = {
		Frames = {
			[1] = "19 20 21 22 23 24",
			[2] = "23",
			[3] = "23 21",
			[4] = "23 21 19",
			[5] = "21 19",
			[6] = "19",
			[7] = "24",
			[8] = "24 22",
			[9] = "24 22 20",
			[10] = "22 20",
			[11] = "20",
		},
		Sequences = {
			["SWEEP"] = sequence():Add( 2,0,2,0,3,0,3,0,4,0,4,0,5,0,5,0,6,0,6,0,0,7,0,7,0,8,0,8,0,9,0,9,0,10,0,10,0,11,0,11,0,0 ):SetTiming( 1/70 ),
		}
	},
	Corners = {
		Frames = {
			[1] = "7 8 9 10 11 12 13 14 15 16 17 18",
			[2] = "7 9 11 13 15 17",
			[3] = "8 10 12 14 16 18",
		},
		Sequences = {
			["FLASH"] = sequence():Add( 2,0,2,0,3,0,3,0 ):SetTiming( 1/15 ),
		}
	},
	ForwardIllumination = {
		Off = "PASS",
		Frames = {
			[1] = "[W] 1 2 3 4 5 6 7 8 9 10 11 12 28",
			[2] = "[W] 3 4",
		},
		Sequences = {
			["FLOOD"] = { 1 },
			["TKDN"] = { 2 }
		}
	},
	LeftAlley = {
		Off = "PASS",
		Frames = {
			[1] = "[W] 25"
		},
		Sequences = {
			["ON"] = { 1 }
		}
	},
	RightAlley = {
		Off = "PASS",
		Frames = {
			[1] = "[W] 26"
		},
		Sequences = {
			["ON"] = { 1 }
		}
	},
	Traffic = {
		Frames = {
			[1] = "[A] 20",
			[2] = "[A] 22 20",
			[3] = "[A] 24 22 20",
			[4] = "[A] 23 24 22 20",
			[5] = "[A] 21 23 24 22 20",
			[6] = "[A] 19 21 23 24 22 20",
			[7] = "[A] 19 21 23 24 22",
			[8] = "[A] 19 21 23 24",
			[9] = "[A] 19 21 23",
			[10] = "[A] 19 21",
			[11] = "[A] 19",
			[12] = "[A] 23 24",
			[13] = "[A] 21 23 24 22",
			[14] = "[A] 19 21 23 24 22 20",
			[15] = "[A] 19 21 22 20",
			[16] = "[A] 19 20"
 		},
		Sequences = {
			["LEFT"] = sequence():Sequential( 1, 11 ):Add( 0 ):SetTiming( .273 ),
			["RIGHT"] = sequence():Sequential( 11, 1 ):Add( 0 ):SetTiming( .273 ),
			["CENOUT"] = sequence():Sequential( 12, 16 ):Add( 0 ):SetTiming( .273 ),

			SIGLEFT = sequence():Alternate(11,0,10),
			SIGRIGHT = sequence():Alternate(1,0,10),
			HAZARD = sequence():Alternate(16,0,10),
		}
	},
	WACBrake = {
		Frames = {
			[1] = "[R] 21 22"
		},
		Sequences = {
			["BRAKE"] = { 1 }
		}
	},
	Signal = {
		Frames = {
			[1] = "[A] 20",
			[2] = "[A] 19",
			[3] = "[A] 19 20"
 		},
		Sequences = {
			SIGLEFT = sequence():Alternate(2,0,10),
			SIGRIGHT = sequence():Alternate(1,0,10),
			HAZARD = sequence():Alternate(3,0,10),
		}
	},
}

COMPONENT.InputPriorities = {
	["Virtual.Warning+Brake"] = 101,
}

COMPONENT.VirtualOutputs = {
	["Virtual.Warning+Brake"] = {
		{
			Mode = "BRAKE",
			Conditions = {
				["Vehicle.Brake"] = { "BRAKE" }
			}
		}
	}
}

COMPONENT.Inputs = {
	["Vehicle.Brake"] = {
		["BRAKE"] = {
			WACBrake = "BRAKE"
		}
	},
	["Emergency.Warning"] = {
		["MODE1"] = {
			All = "REAR",
		},
		["MODE2"] = {
			All = "FULL",
		},
		["MODE3"] = {
			Front_center = "SWEEP",
			Rear_center = "SWEEP",
			Corners = "FLASH",
		}
	},
	["Emergency.SceneForward"] = {
		["ON"] = { ForwardIllumination = "TKDN" },
		["FLOOD"] = { ForwardIllumination = "FLOOD" }
	},
	["Emergency.SceneLeft"] = {
		["ON"] = { LeftAlley = "ON" },
	},
	["Emergency.SceneRight"] = {
		["ON"] = { RightAlley = "ON" },
	},
	["Emergency.Directional"] = {
        ["LEFT"] = { Traffic = "LEFT" },
        ["RIGHT"] = { Traffic = "RIGHT" },
        ["CENOUT"] = { Traffic = "CENOUT" }
	},
	["Vehicle.Signal"] = {
		["LEFT"] = {
			Signal = "SIGLEFT",
		},
		["RIGHT"] = {
			Signal = "SIGRIGHT",
		},
		["HAZARD"] = {
			Signal = "HAZARD",
		}
	},
}