extends Node
class_name PlayerCodeWord

var letters: Array[PlayerLetter] = []

## Converts the code word to a plain [String]
func as_str() -> String:
	var res: String = ""

	for letter in letters:
		res += Vocabulon.letter_to_string(letter.letter)

	return res

## Converts the code word to a Rich Text Format for the display
func to_rtf() -> String:
	var rtf: String = ""

	# Formating of each letter
	for letter in letters:
		var color: String = "1e3528"

		# If letter is active, it appears in yellow
		if letter.state:
			color = "ffc349"

		rtf += "[color=#" + color + "]" + Vocabulon.letter_to_string(letter.letter) + "[/color]"

	return rtf