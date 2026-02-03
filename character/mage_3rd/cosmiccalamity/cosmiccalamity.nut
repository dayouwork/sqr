function checkExecutableSkill_cosmiccalamity(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_cosmiccalamity);

	if (isUse) {
//	dofile("test.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("cosmiccalamitypos").clear_vector();
	obj.getVar("cosmiccalamitypos").push_vector(posX);
	obj.getVar("cosmiccalamitypos").push_vector(posY);
	obj.getVar("cosmiccalamitypos").push_vector(posZ);
	sq_flashScreen(obj, 0, 6000, 500, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

		obj.sq_AddSetStatePacket(STATE_cosmiccalamity , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_cosmiccalamity(obj)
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


function onSetState_cosmiccalamity(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
obj.setObjectHeight(1000);//????
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_cosmiccalamity_body);


			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);


//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}






function onEndCurrentAni_cosmiccalamity(obj)
{
 obj.setObjectHeight( -1);//??????
	local srcX = obj.getVar("cosmiccalamitypos").get_vector(0);
	local srcY = obj.getVar("cosmiccalamitypos").get_vector(1);
	local srcZ = obj.getVar("cosmiccalamitypos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
}



function onKeyFrameFlag_cosmiccalamity(obj,flagIndex)
{
	if(!obj)
		return false;
		if (flagIndex == 0)
		{
obj.sq_SetShake(obj,12,80);//?_??
//ENUM_DRAWLAYER_BOTTOM=??
//ENUM_DRAWLAYER_COVER=????
//ENUM_DRAWLAYER_NORMAL=????
obj.sq_SendCreatePassiveObjectPacket(243161, 0, 20, -60, 1);
		local farback_00 = "character/mage/effect/animation/cosmiccalamity/scene1/scene1_farback_00.ani";
		image_Create(obj,farback_00,ENUM_DRAWLAYER_BOTTOM,-70,0,0,0,80,0,100,"noto5");//??????
		local bottom_00 = "character/mage/effect/animation/cosmiccalamity/scene1/scene1_bottom_00.ani";
		image_Create(obj,bottom_00,ENUM_DRAWLAYER_BOTTOM,-70,0,0,0,80,0,100,"noto4");//?????

		local scene1_front_00 = "character/mage/effect/animation/cosmiccalamity/scene1/scene1_front_00.ani";
		image_Create(obj,scene1_front_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,80,0,100,"noto6");//????
				local back_00 = "character/mage/effect/animation/cosmiccalamity/scene1/scene1_back_00.ani";
		image_Create(obj,back_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,50,0,100,"noto3");//??????????

}

		if (flagIndex == 13)
		{
obj.sq_SendCreatePassiveObjectPacket(99129, 0, 20, -60, 1);
		}

		if (flagIndex == 50)
		{

				obj.sq_SetShake(obj,12,80);//?_??
		local scene3_back_00 = "character/mage/effect/animation/cosmiccalamity/scene3/scene3_back_00.ani";
		image_Create(obj,scene3_back_00,ENUM_DRAWLAYER_COVER,0,-80,0,0,30,0,100,"noto7");//???
		local scene2_front_00 = "character/mage/effect/animation/cosmiccalamity/scene2/scene2_front_00.ani";
		image_Create(obj,scene2_front_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"noto1");//???

}



		if (flagIndex == 60)
		{
		local mage_elementalmaster_neo = "etc/ultimateskillani/mage_elementalmaster_neo.ani";
		image_Create(obj,mage_elementalmaster_neo,ENUM_DRAWLAYER_COVER,-460,-480,0,0,100,0,100,"3rd");//?????
		}


		if (flagIndex == 80)
		{
				obj.sq_SetShake(obj,12,80);//?_??

		local scene3_front_00 = "character/mage/effect/animation/cosmiccalamity/scene3/scene3_front_00.ani";
		image_Create(obj,scene3_front_00,ENUM_DRAWLAYER_BOTTOM,0,-80,0,0,80,0,100,"noto8");//??????
}




		if (flagIndex == 90)
		{
				obj.sq_SetShake(obj,12,80);//?_??

		local scene4_front_00 = "character/mage/effect/animation/cosmiccalamity/scene4/scene4_front_00.ani";
		image_Create(obj,scene4_front_00,ENUM_DRAWLAYER_COVER,0,-80,0,0,100,0,100,"noto9");//???????
//		local hit =obj.sq_GetIntData(SKILL_cosmiccalamity,1)
		obj.sq_StartWrite();
		obj.sq_WriteDword(2);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);




}


if(flagIndex == 120)
{
		local hit =obj.sq_GetIntData(SKILL_cosmiccalamity,1);
		obj.sq_StartWrite();
		obj.sq_WriteDword(3);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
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

	print(" image_Create");

		//local noto = obj.getVar("noto").get_obj_vector(0);
		//print(" noto:" + noto);
		//if(noto)
		//noto.setValid(false);

}




//ENUM_DRAWLAYER_BOTTOM=??
//ENUM_DRAWLAYER_COVER=????
//ENUM_DRAWLAYER_NORMAL????

