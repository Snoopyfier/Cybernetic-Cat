function playMana()
{
	roll += 1
	
	if roll > 20 and keyboard_check_pressed(vk_space)
	{
		leftHand = irandom_range(0,5);
		rightHand = irandom_range(0,5);
	
		mana += leftHand + rightHand;
		roll = 0;
	}
}

function playSpend()
{}

function playDecieve()
{}

function playResolvePile()
{}

function playEndStep()
{}