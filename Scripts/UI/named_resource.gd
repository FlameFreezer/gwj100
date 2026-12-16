class_name NamedResource extends Resource

@export var name: StringName
@export var description: StringName

var desc_header: String = ""

func generate_description() -> String:
	return "%s\n%s\n\n%s" % [name, desc_header, description]
