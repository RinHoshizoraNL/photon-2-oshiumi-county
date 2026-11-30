if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent()
local sequence = Photon2.SequenceBuilder.New

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "Cj24, Schmal",
	Code = "Schmal"
}

COMPONENT.Title = [[Federal Signal SpectraLux ILS Oshiumi County Sheriff]]
COMPONENT.Category = "Interior"
COMPONENT.Model = "models/schmal/fedsig_spectralux_ils.mdl"

COMPONENT.Preview = {
	Position = Vector( 0, 0, -0.5 ),
	Angles = Angle( 0, 180, 0 ),
	Zoom = 1.2
}

COMPONENT.DefineOptions = {
	["Width"] = {
		Arguments = { { "width", "number" } },
		Description = "Sets the width between each side.",
		Action = function( self, width )
			-- TODO: verify this if this is necessary and/or works
			local scale = self.Scale or 1
			width = width * scale
			self.Bones = self.Bones or {}
			self.Bones["right"] = self.Bones["right"] or { Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), scale }
			self.Bones["left"] = self.Bones["left"] or { Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), scale }
			self.Bones["right"][1][1] = -width
			self.Bones["left"][1][1] = width
		end
	},
	["Angle"] = {
		Arguments = { { "angle", "number" } },
		Description = "Sets the outward angle of the lightbar.",
		Action = function( self, angle )
			local scale = self.Scale or 1
			self.Bones = self.Bones or {}
			self.Bones["right"] = self.Bones["right"] or { Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), scale }
			self.Bones["left"] = self.Bones["left"] or { Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), scale }
			self.Bones["right"][2][2] = -angle
			self.Bones["left"][2][2] = angle
		end
	}
}

COMPONENT.Templates = {
	["2D"] = {
		Primary = {
			Width 		= 5.2,
			Height		= 2,
			Detail 		= PhotonMaterial.GenerateLightQuad("photon/lights/fs_valor_detail.png").MaterialName,
			Shape 		= PhotonMaterial.GenerateLightQuad("photon/lights/fs_valor_shape.png").MaterialName,
			Scale 		= 1.4,
			Ratio 		= 2,
			VisibilityRadius = 0.5
		},
	},
	["Projected"] = {
		TakedownIllumination = {
			Material = "photon/flashlight/led_linear.png",
			Brightness = 1.5,
			VerticalFOV = 90,
			HorizontalFOV = 120
		},
	}
}

COMPONENT.States = {
	[1] = "R",
	[2] = "B",
	[3] = "W"
}

COMPONENT.StateMap = "[R] 3 4 5 6 7 8 [W] 1 2"

-- yeah... these bones are fucking flipped

COMPONENT.Elements = {
	[1] = { "Primary", Vector( -5.7, -1.45, -0.63 ), Angle( 0, 180 + 16, 0 ), BoneParent = 2 },
	[2] = { "Primary", Vector( 5.7, -1.45, -0.63 ), Angle( 0, 180 - 16, 0 ), BoneParent = 1 },

	[3] = { "Primary", Vector( -1.7, -1.1, -0.63 ), Angle( 0, 180 - 6, 0 ), BoneParent = 2 },
	[4] = { "Primary", Vector( 1.7, -1.1, -0.63 ), Angle( 0, 180 + 6, 0 ), BoneParent = 1 },

	[5] = { "Primary", Vector( 2.31, -1.53, -0.63 ), Angle( 0, 180 - 6, 0 ), BoneParent = 2 },
	[6] = { "Primary", Vector( -2.31, -1.53, -0.63 ), Angle( 0, 180 + 6, 0 ), BoneParent = 1 },

	[7] = { "Primary", Vector( 6.55, -1.62, -0.63 ), Angle( 0, 180 + 5, 0 ), BoneParent = 2 },
	[8] = { "Primary", Vector( -6.55, -1.62, -0.63 ), Angle( 0, 180 - 5, 0 ), BoneParent = 1 },

	[9] = { "TakedownIllumination", Vector( 0, -1.62, -0.63 ), Angle( 0, 180, 0 ), BoneParent = 2 },
	[10] = { "TakedownIllumination", Vector( 0, -1.62, -0.63 ), Angle( 0, 180, 0 ), BoneParent = 1 },
}

COMPONENT.Segments = {
	Main = {
		Frames = {
			[1] = "3 4 5 6 7 8",
			[2] = "3 4",
			[3] = "5 6 7 8",
		},
		Sequences = {
			["ON"] = { 1 },
			["MODE1"] = sequence():Alternate(2,3,6),
			["MODE2"] = sequence():QuadFlash( 2, 3 ):SetTiming( 1/20 ),
			["OFF"] = { 0 }
		}
	},
	["Takedown"] = {
		Frames = {
			[1] = "1 2",
			[2] = "1",
			[3] = "2",
		},
		Sequences = {
			["ON"] = { 1 },
			["MODE3"] = sequence():Alternate(2,3,4),
		}
	},
}

COMPONENT.Inputs = {
	["Emergency.Warning"] = {
		["MODE1"] = {
			Main = "MODE1",
		},
		["MODE2"] = {
			Main = "MODE2",
		},
		["MODE3"] = {
			Main = "MODE2",
			Takedown = "MODE3",
		},
	},
	["Emergency.SceneForward"] = {
		["ON"] = {
			Takedown = "ON"
		},
		["FLOOD"] = {
			Takedown = "ON"
		}
	},
}