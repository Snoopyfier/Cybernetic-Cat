
function countScript(_num, _alt, _placer, _multi, _type)
{
    var stringify = string(_num);
    var item = 0;
    var placeX = 0;
    var placeY = 0;

    for (var i = 0; i < string_length(stringify); i += 1)
    {
        item = real(string_char_at(stringify, string_length(stringify) - i));

        if (_type == 1)
        {
            var digitWidth = 174 * 0.19 * _multi;
            var digitHeight = sprite_get_height(sNumbers) * 0.19 * _multi;
            var gap = _alt * _multi;

            var totalWidth = string_length(stringify) * digitWidth
                           + (string_length(stringify) - 1) * gap;

            placeX = _placer - totalWidth / 2
                   + i * (digitWidth + gap);

            placeY = 384 - digitHeight / 2;
        }
        else
        {
            placeX = _placer - (i * (174 * _multi + _alt)) / 2;
            placeY = 0;
        }

        draw_sprite_ext(sNumbers, item, placeX, placeY,
                        0.19 * _multi, 0.19 * _multi,
                        0, c_white, 1);
    }
}


function resolveScale(){
	if (pop == 1 and !popGrowing)
	{
	    popGrowing = true;
	    popScale = 1;
	    pop = 0;
	    popVisible = true;
	    popTimer = 0;
	}

	if (popGrowing)
	{
	    popScale += 0.1;

	    if (popScale >= 1.5)
	    {
	        popScale = 1.5;
	        popGrowing = false;
			popTimer = game_get_speed(gamespeed_fps) * 0.75;
	    }
	}
	else if (popVisible && popTimer > 0)
	{
	    popTimer--;

	    if (popTimer <= 0)
	    {
	        popVisible = false;
	    }
	}
}