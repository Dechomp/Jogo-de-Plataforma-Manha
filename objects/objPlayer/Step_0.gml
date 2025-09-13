#region Movimentação
	//Teclas
	teclasCima  = keyboard_check_pressed(vk_up)    or keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	teclasBaixo = keyboard_check(vk_down)  or keyboard_check(ord("S"))
	teclasDir   = keyboard_check(vk_right) or keyboard_check(ord("D"))
	teclaEsq    = keyboard_check(vk_left)  or keyboard_check(ord("A"))
	
	//Movimentação horizontal
	movimentacaoHorizontal = (- teclaEsq + teclasDir) * velocidade
	
	//Gravidade do jogo
	movimentacaoVertical += gravidade
	
	//Colisao Vertical abaixo
	if place_meeting(x, y + movimentacaoVertical, objChao) and movimentacaoVertical > 0{
		while ! place_meeting(x, y + sign(movimentacaoVertical), objChao) and sign(movimentacaoVertical) < 0{
			y += sign(movimentacaoVertical)
		}

		movimentacaoVertical = 0
	}
	
	//Colisao Horizontal
	if place_meeting(x + movimentacaoHorizontal, y, objChao){
		while ! place_meeting(x + sign(movimentacaoHorizontal), y, objChao){
			x += sign(movimentacaoHorizontal)
		}
		movimentacaoHorizontal = 0
	}
	
	x += movimentacaoHorizontal
	y += movimentacaoVertical
	
	if teclasCima and place_meeting(x, y + 10, objChao){
		movimentacaoVertical -= 10
	}
	
	if movimentacaoHorizontal < 0 and image_xscale > 0{
		image_xscale *= -1
	}
	
	if movimentacaoHorizontal > 0 and image_xscale < 0{
		image_xscale *= -1
	}
#endregion

#region Controle da vida
	if y >= room_height{
		room_restart()
	}
#endregion