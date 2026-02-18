extends Control

#perfect ffff9a e6a50e
#great  ffcfe8 ff82c3
#good c9e3ff 6bb2ff
#bad b1d1b0 6c9e6a
#miss e6e6e6 bababa

func SetTextInfo(text):
	$RichTextLabel.text = text
	
	match text:
		"PERFECT":
			$RichTextLabel.set("theme_override_colors/default_color", Color("ffff9a"))
			$RichTextLabel.set("theme_override_colors/font_outline_color", Color("e6a50e"))
		"GREAT":
			$RichTextLabel.set("theme_override_colors/default_color", Color("ffcfe8"))
			$RichTextLabel.set("theme_override_colors/font_outline_color", Color("dc0093ff"))
		"GOOD":
			$RichTextLabel.set("theme_override_colors/default_color", Color("c9e3ff"))
			$RichTextLabel.set("theme_override_colors/font_outline_color", Color("007ee0ff"))
		"BAD":
			$RichTextLabel.set("theme_override_colors/default_color", Color("c5dfc4ff"))
			$RichTextLabel.set("theme_override_colors/font_outline_color", Color("3f623dff"))
		"MISS":
			$RichTextLabel.set("theme_override_colors/default_color", Color("e6e6e6"))
			$RichTextLabel.set("theme_override_colors/font_outline_color", Color("727272ff"))
		
