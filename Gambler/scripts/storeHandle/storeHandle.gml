function storeDraw(){
	if shop == 1
	{
		draw_sprite_ext(sShopBG, 0, 224, 170, 2.1, 1.3, 0, c_white, 1);
	}
}

function storeHandle(){
	if keyboard_check_pressed(ord("E")){shop -= 1; shop = abs(shop);}	
}