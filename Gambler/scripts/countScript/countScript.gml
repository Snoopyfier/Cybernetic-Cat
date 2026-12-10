function countScript(_num, _alt){
	var stringify = string(_num)
	var item = 0;
	var placeX = 0;
	for (var i = 0; i < string_length(stringify); i += 1)
	{
		item = real(string_char_at(stringify, string_length(stringify) - i));
		placeX = 1184 - (i) * 174 + _alt * i;
		draw_sprite_ext(sNumbers, real(item), placeX, 0, 0.19, 0.19, 0, c_white, 1);
	}
}