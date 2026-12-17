@tool
class_name TargetingRange extends Area3D

const shadow_scale_meters := Vector3(0.388, 0.392, 1.0)

var radius: float:
	set(value):
		radius = value
		$Shadow.scale = shadow_scale_meters * radius
		($CollisionShape3D.shape as CylinderShape3D).radius = radius
