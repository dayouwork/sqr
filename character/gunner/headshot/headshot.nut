
function onSetState_headshot(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(203);
			obj.sq_PlaySound("GN_WESTERN_FIRE");
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			local headshot = "character/gunner/effect/animation/turningshoot/outstanding/outstanding_weternfire_bullet_trail.ani";
			image_Create_headshot(obj, headshot, ENUM_DRAWLAYER_NORMAL, 200, 0, 0, 0, 150, 0, 100, "headshot", speed);
	}
}


function onKeyFrameFlag_headshot(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(300);
			obj.sq_SendCreatePassiveObjectPacket(24334, 0, 260, 0, 160);
		}
		if (flagIndex == 10002)
		{
			local headshot1 = "character/gunner/effect/animation/headshotup.ani";
			image_Create_headshot(obj, headshot1, ENUM_DRAWLAYER_NORMAL, 90, 0, 110, 0, 150, 0, 100, "headshot1", 1.0);
		}
	}
	return true;
}

function onEndCurrentAni_headshot(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function image_Create_headshot(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,Xpos,Ypos,Zpos,angle,sizeRate,Parent,Speed,Push_obj,SpeedRate)
{
	local image = sq_CreateDrawOnlyObject(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), Xpos);
	image.setCurrentPos(posX,obj.getYPos() + Ypos,obj.getZPos() + Zpos);
	local rotate = angle.tointeger() * 0.017453;
	image.setCustomRotate(true,rotate);
	local imageAni = image.getCurrentAnimation();
	local size = sizeRate.tofloat() / 100.0;
	imageAni.setSpeedRate(100.0 * SpeedRate);
	imageAni.Proc();
	imageAni.setImageRateFromOriginal(size, size);
	imageAni.setAutoLayerWorkAnimationAddSizeRate(size);
	if (Speed == 101) 
	{
			image.setCurrentDirection(0);
	}
	if (Speed == 102) 
	{
			image.setCurrentDirection(1);
	}
	else
	{
			image.setCurrentDirection(obj.getDirection());
	}
}