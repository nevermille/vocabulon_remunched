extends Node
class_name Vocabulon

## The alphabet in enum format
enum Letter {A = 0, B = 1, C = 2, D = 3, E = 4, F = 5, G = 6, H = 7, I = 8, J = 9, K = 10, L = 11, M = 12, N = 13,
	O = 14, P = 15, Q = 16, R = 17, S = 18, T = 19, U = 20, V = 21, W = 22, X = 23, Y = 24, Z = 25}
## The alphabet in [String] format
const ALPHABET: Array[String] = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q",
	"R", "S", "T", "U", "V", "W", "X", "Y", "Z"]

## A dictionary of characters to replace
## For ease of use, we only use the 26 plain letters of the alphabet
const CHAR_REPLACE: Dictionary[String, String] = {
	"à": "a", "â": "a", "æ": "ae",
	"ç": "c",
	"é": "e", "è": "e", "ê": "e", "ë": "e",
	"î": "i", "ï": "i",
	"ô": "o", "œ": "oe",
	"ù": "u", "û": "u", "ü": "u"
}

## Converts a [Letter] to a [String]
static func letter_to_string(letter: Letter) -> String:
	return ALPHABET[letter]

## Converts a [String] to a [Letter]
static func string_to_letter(s: String) -> Letter:
	return ALPHABET.find(s) as Letter

## Converts a [String] to the Vocabulon format
## Vocabulon only uses the 26 letters of the alphabet
## so the word "étagère" becomes "ETAGERE"
static func string_to_vocabulon_format(s: String) -> String:
	var final_string: String = ""

	# We replace non ascii characters with their equivalents
	for c in s:
		if CHAR_REPLACE.has(c):
			final_string += CHAR_REPLACE[c]
		else:
			final_string += c

	return final_string.to_upper()

## Converts a [String] to an array of [Letter]
static func string_to_letters(s: String) -> Array[Letter]:
	var formatted_string: String = string_to_vocabulon_format(s)
	var res: Array[Letter] = []

	for c in formatted_string:
		res.push_back(string_to_letter(c))

	return res