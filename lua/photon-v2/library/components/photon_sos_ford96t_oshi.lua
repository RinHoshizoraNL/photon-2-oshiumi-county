if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent()

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "Schmal",
	Code = "Schmal"
}

COMPONENT.Title = [[Ford 96T Oshiumi County Sheriff]]
COMPONENT.Category = "Special"
COMPONENT.Model = "models/schmal/ford_96t.mdl"

COMPONENT.Templates = {
	["2D"] = {
		Light = {
			Width = 2.75,
			Height = 1.3525,
			Detail = PhotonMaterial.GenerateLightQuad( "photon/lights/ford96t_detail.png" ).MaterialName,
			Shape = PhotonMaterial.GenerateLightQuad( "photon/lights/ford96t_shape.png" ).MaterialName,
			VisibilityRadius = 0.1
		}
	}
}

COMPONENT.States = {
	[1] = "R",
	[2] = "B",
	[3] = "A"
}

COMPONENT.Elements = {
	[1] = { "Light", Vector( 5.92, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 0 },
	[2] = { "Light", Vector( -5.92, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 1 },

	[3] = { "Light", Vector( 2.95, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 0 },
	[4] = { "Light", Vector( -2.95, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 1 },
	
	[5] = { "Light", Vector( -0, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 0 },
	[6] = { "Light", Vector( -0, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 1 },
	
	[7] = { "Light", Vector( -2.95, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 0 },
	[8] = { "Light", Vector( 2.95, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 1 },
	
	[9] = { "Light", Vector( -5.92, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 0 },
	[10] = { "Light", Vector( 5.92, -1.25, -.02 ), Angle( 0, 180, 0 ), BoneParent = 1 },
}

COMPONENT.StateMap = "[B] 1 2 3 4 [R] 5 6 7 8 9 10"  

COMPONENT.SubMaterials = {
	-- [1] = "photon/common/blank"
}

local sequence = Photon2.SequenceBuilder.New

COMPONENT.Segments = {
	["All"] = {
		Frames = {
			[1] = "1 2 3 4 5 6 7 8 9 10",
			[2] = "1 2 3 4",
			[3] = "5 6 7 8 9 10",
		},
		Sequences = {
			["ON"] = { 1 },
			["FLASH"] = sequence():QuadFlash( 3, 2 ):SetTiming( 1/20 ),
			["SLOW"] = { 2,2,2,2,3,3,3,3 },
		}
	},
	DVI = {
		Frames = {
			[0] = "[~B*0.5] 1 2 3 4 [~R*0.5] 5 6 7 8 9 10",
			[1] = "5:~R 6:~R 7:~R 8:~R 9:~R 10:~R",
			[2] = "1:~B 2:~B 3:~B 4:~B",
		},
		Sequences = {
			["ON"] = sequence():Sequential(2, 1):Stretch(10),
		}
	},
	Brake = {
		Frames = {
			[1] = "[R] 1 2 3 4 5 6 7 8 9 10"
		},
		Sequences = {
			["BRAKE"] = { 1 }
		}
	},
	Signal = {
		Frames = {
			[1] = "[A] 3",
			[2] = "[A] 3 5",
			[3] = "[A] 3 5 7",
			[4] = "[A] 3 5 7 9",
			[5] = "[A] 5 7 9",
			[6] = "[A] 7 9",
			[7] = "[A] 9",
			[8] = "[A] 4",
			[9] = "[A] 4 6",
			[10] = "[A] 4 6 8",
			[11] = "[A] 4 6 8 10",
			[12] = "[A] 6 8 10",
			[13] = "[A] 8 10",
			[14] = "[A] 10",
			[15] = "[A] 4 6 8 10 3 5 7 9",
		},
		Sequences = {
			SIGLEFT = { 1,2,3,4,5,6,7,0 },
			SIGRIGHT = { 8,9,10,11,12,13,14,0 },
			HAZARD = sequence():Alternate(15,0,8),
		}
	},
}

COMPONENT.Inputs = {
	["Vehicle.Brake"] = {
		["BRAKE"] = {
			Brake = "BRAKE"
		}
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
	["Emergency.Warning"] = {
		["MODE1"] = {
			All = "SLOW"
		},
		["MODE2"] = {
			All = "SLOW"
		},
		["MODE3"] = {
			All = "FLASH"
		}
	},
}