class_name TalentTooltip
extends VBoxContainer
## Ayuda de un talento: nombre, rango, texto, lo que da ahora y el siguiente punto, y lo que le falta (en rojo).

const SCENE := preload("res://src/ui/panels/talent_tooltip.tscn")


static func make(talent: TalentData, tree: TalentTree, player: Player3D) -> TalentTooltip:
	var tip := SCENE.instantiate() as TalentTooltip
	tip.fill(talent, tree, player)
	return tip


func fill(talent: TalentData, tree: TalentTree, player: Player3D) -> void:
	var rank := player.talent_rank(talent)
	%Name.text = talent.display_name
	%Name.add_theme_color_override(&"font_color", tree.color.lightened(0.3))
	%Rank.text = "%s · rango %d / %d%s" % [tree.display_name, rank, talent.max_rank, " · clave" if talent.capstone else ""]
	%Description.text = talent.description
	%Description.visible = talent.description != ""
	var now := talent.stat_lines(rank)
	%Now.text = "\n".join(now)
	%Now.visible = rank > 0
	%NextTitle.visible = rank < talent.max_rank
	%Next.visible = rank < talent.max_rank
	%NextTitle.text = "Primer punto:" if rank == 0 else "Siguiente punto:"
	%Next.text = "\n".join(talent.stat_lines(1))
	var missing := PackedStringArray()
	var need := talent.row * tree.points_per_row
	if player.tree_points(tree) - rank < need:
		missing.append("Pide %d puntos en %s" % [need, tree.display_name])
	for parent in talent.requires:
		if player.talent_rank(parent) < parent.max_rank:
			missing.append("Pide %s al máximo" % parent.display_name)
	for id in talent.other_tree_points:
		var other_points := 0
		var other_name := String(id)
		for other in player.legacy_trees:
			if other.id == id:
				other_points = player.tree_points(other)
				other_name = other.display_name
		if other_points < talent.other_tree_points[id]:
			missing.append("Pide %d puntos en %s" % [talent.other_tree_points[id], other_name])
	%Missing.text = "\n".join(missing)
	%Missing.visible = not missing.is_empty()
	if missing.is_empty() and rank < talent.max_rank and player.legacy_points <= 0:
		%Missing.text = "Sin puntos de Legado (1 por nivel)"
		%Missing.visible = true
