if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent()

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "SGM",
	Code = "Rin Hoshizora"
}

COMPONENT.Title = [[Code3 Excalibur Oshiumi County Sheriff(48")]]
COMPONENT.Category = "Lightbar"
COMPONENT.Model = "models/sentry/props/excalibur.mdl"

COMPONENT.Preview = {
	Position = Vector(),
	Angles = Angle( 0, 90, 0 ),
	Zoom = 1
}

COMPONENT.SubMaterials = {
	[4] = "schmal/photon/fedsig_visionslr/lens_pod_4",
}

local size = 6

COMPONENT.Templates = {
	["2D"] = {
		Main = {
			Width  = 5.6,
			Height = 1.1,
			Detail = PhotonMaterial.GenerateLightQuad("photon/lights/whe_ion_detail.png").MaterialName,
			Shape = PhotonMaterial.GenerateLightQuad("photon/lights/whe_ion_shape.png").MaterialName,
			Scale = 1.2,
			Ratio = 1.2
		},
		Traffic = {
			Width 	= 5,
			Height	= 3.5,
			Shape = PhotonMaterial.GenerateLightQuad("photon/lights/sm_whe_lib_ii_6x2_shape.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("photon/lights/sm_whe_lib_ii_6x2_detail.png").MaterialName,
			Scale = 1
		},
	},
}

COMPONENT.StateMap = "[A] 2 3 4 5 6 7 8 9 10 15 16 17 18 21 22 [W] 1 11 12 13 14 [R] 19 20"

COMPONENT.Elements = {
	--MAIN FRONT
	[1] = { "Main", Vector( 0, -4, 5 ), Angle( 0, 180, 0 ) },
	[2] = { "Main", Vector( 10.85, -4, 5 ), Angle( 0, 180, 0 ) },
	[3] = { "Main", Vector( -10.85, -4, 5 ), Angle( 0, 180, 0 ) },
	[4] = { "Main", Vector( 20.5, -2.8, 5 ), Angle( 0, 194.5, 0 ) },
	[5] = { "Main", Vector( -20.5, -2.8, 5 ), Angle( 0, 165.5, 0 ) },
    --MAIN REAR
	[6] = { "Main", Vector( 0, 4, 5 ), Angle( 0, 0, 0 ) },
	[7] = { "Main", Vector( 10.85, 4, 5 ), Angle( 0, 0, 0 ) },
	[8] = { "Main", Vector( -10.85, 4, 5 ), Angle( 0, 0, 0 ) },
	[9] = { "Main", Vector( 20.5, 2.8, 5 ), Angle( 0, -14.5, 0 ) },
	[10] = { "Main", Vector( -20.5, 2.8, 5 ), Angle( 0, 14.5, 0 ) },
	--LOWER FRONT
	[11] = { "Main", Vector( 13.3, -4.8, 3.4 ), Angle( 0, 180, 0 ) },
	[12] = { "Main", Vector( -13.3, -4.8, 3.4 ), Angle( 0, 180, 0 ) },
	[13] = { "Main", Vector( 22.7, -3.3, 3.4 ), Angle( 0, 215, 0 ) },
	[14] = { "Main", Vector( -22.7, -3.3, 3.4 ), Angle( 0, 145, 0 ) },
	--TRAFFIC
	[15] = { "Traffic", Vector( 2.95, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[16] = { "Traffic", Vector( -2.95, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[17] = { "Traffic", Vector( 9.55, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[18] = { "Traffic", Vector( -9.55, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[19] = { "Traffic", Vector( 14.55, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[20] = { "Traffic", Vector( -14.55, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[21] = { "Traffic", Vector( 19.55, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
	[22] = { "Traffic", Vector( -19.55, 4.9, 3.35 ), Angle( 0, 0, 0 ) },
}

local sequence = Photon2.SequenceBuilder.New

COMPONENT.ElementGroups = {

}

COMPONENT.Segments = {
	All = {
		Frames = {
			[1] = "1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22",
		},
		Sequences = {
			["ON"] = { 1 },
		}
	},
	Front = {
		Frames = {
			[1] = "4 5",
			[2] = "2 3",
			[3] = "1",
			[4] = "1 2",
			[5] = "1 2 4",
			[6] = "2 4",
			[7] = "4",
			[8] = "1",
			[9] = "1 3",
			[10] = "1 3 5",
			[11] = "3 5",
			[12] = "5",
		},
		Sequences = {
			["IMPALA2"] = sequence():QuadFlash( 1, 2 ):SetTiming( 1/20 ),
			["FPIU2"] = { 2,2,2,2,1,1,1,1 },
			["STAGE3"] = sequence():Add( 3,0,3,0,4,0,4,0,5,0,5,0,6,0,6,0,7,0,7,0,8,0,8,0,9,0,9,0,10,0,10,0,11,0,11,0,12,0,12,0 ):SetTiming( 1/70 ),
		}
	},
	Rear = {
		Frames = {
			[1] = "7 8",
			[2] = "6 9 10",
			[3] = "9",
			[4] = "9 7",
			[5] = "9 7 6",
			[6] = "7 6",
			[7] = "6",
			[8] = "10",
			[9] = "10 8",
			[10] = "10 8 6",
			[11] = "8 6",
			[12] = "6",
		},
		Sequences = {
			["IMPALA1"] = sequence():QuadFlash( 1, 2 ):SetTiming( 1/20 ),
			["FPIU1"] = { 2,2,2,2,1,1,1,1 },
			["STAGE3"] = sequence():Add( 3,0,3,0,4,0,4,0,5,0,5,0,6,0,6,0,7,0,7,0,8,0,8,0,9,0,9,0,10,0,10,0,11,0,11,0,12,0,12,0 ):SetTiming( 1/70 ),
		}
	},
	Traffic = {
		Frames = {
			--SPLIT
			[1] = "15 16",
			[2] = "15 16 17 18",
			[3] = "15 16 17 18 19 20",
			[4] = "15 16 17 18 19 20 21 22",
			[5] = "17 18 19 20 21 22",
			[6] = "19 20 21 22",
			[7] = "21 22",
			--LEFT/RIGHT
			[8] = "22",
			[9] = "22 20",
			[10] = "22 20 18",
			[11] = "22 20 18 16",
			[12] = "22 20 18 16 15",
			[13] = "22 20 18 16 15 17",
			[14] = "22 20 18 16 15 17 19",
			[15] = "22 20 18 16 15 17 19 21",
			[16] = "20 18 16 15 17 19 21",
			[17] = "18 16 15 17 19 21",
			[18] = "16 15 17 19 21",
			[19] = "15 17 19 21",
			[20] = "17 19 21",
			[21] = "19 21",
			[22] = "21",
        },
		Sequences = {
			LEFT = sequence():Add( 8,9,10,11,12,13,14,15,16,17,18,19,20,21,22 ):Stretch( 5 ):Add( 0 ):Hold( 5 ),
			RIGHT = sequence():Add( 22,21,20,19,18,17,16,15,14,13,12,11,10,9,8 ):Stretch( 5 ):Add( 0 ):Hold( 5 ),
			CENOUT = sequence():Add( 1, 2, 3, 4, 5, 6, 7 ):Stretch( 5 ):Add( 0 ):Hold( 5 ),
		}
	},
	Takedown = {
		Frames = {
			[1] = "11 12",
			[2] = "11 12 13 14",
			[3] = "11",
			[4] = "12",
			[5] = "13",
			[6] = "14",
		},
		Sequences = {
			["ON"] = { 1, },
			["FLOOD"] = { 2, },
			["STAGE3"] = { 3,0,3,0,4,0,4,0,5,0,5,0,6,0,6,0 },

		}
	},
	Alley_L = {
		Frames = {
			[1] = "13",
        },
		Sequences = {
			["LEFT"] = { 1, },
		}
	},
	Alley_R = {
		Frames = {
			[1] = "14",
		},
		Sequences = {
			["RIGHT"] = { 1 },
		}
	},
	Signal = {
		Frames = {
			[1] = "21 22",
			[2] = "21",
			[3] = "22",
		},
		Sequences = {
			SIGLEFT = sequence():Alternate(2,0,11),
			SIGRIGHT = sequence():Alternate(3,0,11),
			HAZARD = sequence():Alternate(1,0,11),
		}
	},
	Brake = {
		Frames = {
			[1] = "19 20"
		},
		Sequences = {
			["BRAKE"] = { 1 }
		}
	},
}

COMPONENT.Inputs = {
	["Emergency.Warning"] = {
		["MODE1"] = {
			Rear = "IMPALA1",
		},
		["MODE2"] = {
			Front = "IMPALA2",
			Rear = "IMPALA1",
		},
		["MODE3"] = {
			Front = "STAGE3",
			Rear = "STAGE3",
			Takedown = "STAGE3",
		}
	},
	["Emergency.Directional"] = {
		["LEFT"] = { Traffic = "LEFT" },
		["RIGHT"] = { Traffic = "RIGHT" },
		["CENOUT"] = { Traffic = "CENOUT" }
	},
	["Emergency.SceneForward"] = {
		["ON"] = {
			Takedown = "ON",
		},
		["FLOOD"] = {
			Takedown = "FLOOD",
		},
	},
	["Emergency.SceneLeft"] = {
		["ON"] = {
			Alley_L = "LEFT",
		},
	},
	["Emergency.SceneRight"] = {
		["ON"] = {
			Alley_R = "RIGHT",
		},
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
	["Vehicle.Brake"] = {
		["BRAKE"] = {
			Brake = "BRAKE"
		}
	},
}