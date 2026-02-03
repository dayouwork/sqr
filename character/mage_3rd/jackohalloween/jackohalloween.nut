

function checkExecutableSkill_jackohalloween(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_jackohalloween);

	if (isUse)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);

		obj.sq_AddSetStatePacket(STATE_jackohalloween , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_jackohalloween(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();


	if (state == STATE_STAND)
		return true;

	if(state == STATE_ATTACK)
	{

		return true;
	}


	return true;
}

function onSetState_jackohalloween(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local state = obj.getVar("state").get_vector(0);

	if(state == 0)
	{
		obj.sq_PlaySound("R_WZ_JACKOHALLOWEEN");
		obj.sq_StopMove();
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_jackohalloweenbody_cast);
		obj.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.1, 1.1);
	}
	else if(state == 1)
	{
		obj.sq_StopMove();
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_jackohalloweenbody_shoot);
		obj.sq_SetStaticSpeedInfo(0, 0,0, 4000, 0.0, 0.0);
	}
}

function onEndCurrentAni_jackohalloween(obj)
{
	local state = obj.getVar("state").get_vector(0);
	if(state == 0)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_jackohalloween, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 1)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
	}
}



function onKeyFrameFlag_jackohalloween(obj,flagIndex)
{
	if(!obj)
		return false;
	local state = obj.getVar("state").get_vector(0);

	local Ex = -45;
	if (obj.getDirection() == 0)
	{
		Ex = 45;
	}
	if(state == 0)
	{

		if (flagIndex == 0)
		{
			local exticionendscreencover_00 = "character/mage/effect/animation/jackohalloween/jackohalloweenready_01.ani";
			sq_CreateDrawOnlyObject(obj,exticionendscreencover_00, ENUM_DRAWLAYER_NORMAL, true);
		//	image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//?¬å????
			local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenready.ani";
			sq_CreateDrawOnlyObject(obj,jackohalloweenappear_jackohalloween_02, ENUM_DRAWLAYER_NORMAL, true);
			image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//é£??å¤???????
			
		}
		if (flagIndex == 7)
		{
			local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenstart_12.ani";
		//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,70,0,0,0,100,0,100,"3rd");//??????
		//	sq_CreateDrawOnlyObject(obj,jackohalloweenappear_jackohalloween_02, ENUM_DRAWLAYER_NORMAL, true);
			
			local hit =obj.sq_GetIntData(SKILL_jackohalloween,0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(15);	// id
			obj.sq_WriteDword(hit);	// hit
			obj.sq_SendCreatePassiveObjectPacket(24399, 0, 0, 0, 1);
			
		}
	}

	if(state == 1)
	{

		if (flagIndex == 5)
		{
			local exticionendscreencover_00 = "character/mage/effect/animation/jackohalloween/appear/jackohalloweenappear_jackohalloween.ani";
		//	sq_AddDrawOnlyAniFromParent(obj,exticionendscreencover_00, 20 ,0 ,20);
			//image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_COVER,20,0,20,0,100,0,100,"3rd");//é£??å¤???????
			
			local exticionendscreencover_00 = "character/mage/effect/animation/jackohalloween/appear/jackohalloweendisppear_jackohalloween.ani";
		//	sq_AddDrawOnlyAniFromParent(obj,exticionendscreencover_00, 20 ,0 ,20);
			//image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_COVER,20,0,20,0,100,0,100,"3rd");//é£??å¤???????
			
		}

		if (flagIndex == 6)
		{
			


		}

		if (flagIndex == 7)
		{
			// local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenlavaspitloop_00.ani";
			// image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//???ä¸?
			// local exticionendscreencover_00 = "character/mage/effect/animation/jackohalloween/jackohalloweenlavafloorbottom_lavafloor.ani";
			// image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_BOTTOM,400,0,0,0,100,1,100,"3rd");//??????
			// local exticionendscreencover_00 = "character/mage/effect/animation/jackohalloween/jackohalloweenlavafloortop_circle.ani";
			// image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_COVER,400,0,0,0,100,0,100,"3rd");//???ä¾????

			// local exticionendscreencover_00 = "passiveobject/character/mage1/animation/jackohalloween/magma/jackohalloweenlava_start.ani";
			// image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//???Õù?
			
			

		}
		if (flagIndex == 8)
		{
		//	local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenlavaspitend_jackohollween.ani";
		//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//???çµ??


		}


	}




	return true;
}



function image_Create(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,Xpos,Ypos,Zpos,angle,sizeRate,Parent,Speed,Push_obj)
{
	local image = sq_CreateDrawOnlyObject(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), Xpos);
	image.setCurrentPos(posX,obj.getYPos() + Ypos,obj.getZPos() + Zpos);
	local rotate = angle.tointeger() * 0.017453;
	image.setCustomRotate(true,rotate);
	local imageAni = image.getCurrentAnimation();
	local size = sizeRate.tofloat() / 100.0;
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

	imageAni.setSpeedRate(Speed.tofloat());
	if (Parent == 0)
	{
		sq_moveWithParent(obj, image);
	}
	//obj.getVar(Push_obj).push_obj_vector(image);

	//local noto = obj.getVar("noto").get_obj_vector(0);
	//print(" noto:" + noto);
	//if(noto)
	//noto.setValid(false);

}



