#region Alterar o tamanho da tela
	//Tecla esc
	teclaEsc = keyboard_check_pressed(vk_escape)
	
	teclasF = keyboard_check_pressed(vk_f11) or keyboard_check_released(ord("F"))
	
	if teclaEsc{
		window_set_fullscreen(false)
	}
	
	if teclasF{
		if window_get_fullscreen(){
			window_set_fullscreen(false)
		}
		else{
			window_set_fullscreen(true)
		}
	}

#endregion