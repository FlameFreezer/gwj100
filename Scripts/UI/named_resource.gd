class_name NamedResource extends Resource

@export var name: StringName
@export var description: StringName

var desc_header: String = ""

func generate_description() -> String:
	return "%s\n\n%s" % [desc_header, description]
