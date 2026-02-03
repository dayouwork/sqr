function checkExecutableSkill_doublelightningdragon(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_doublelightningdragon);

	if (isUse) {
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(0);
	obj.sq_AddSetStatePacket(STATE_doublelightningdragon , STATE_PRIORITY_USER, false);
	return true;
	}

	return false;
}



function checkCommandEnable_doublelightningdragon(obj)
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


function onSetState_doublelightningdragon(obj, state, datas, isResetTimer)
{	
	if(!obj) return;

local state = obj.getVar("state").get_vector(0);

	if(state == 0)
	{

	obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_doublelightningdragonsart_body);
}
	if(state == 1)
	{

	obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_doublelightningdragonsin1_body);
	local ani = obj.getCurrentAnimation();
	local delay = ani.getDelaySum(false);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	local ndelay = ani.getDelaySum(false);
	local speed = delay.tofloat() / ndelay.tofloat();
	local doublelightningdragonsin1back_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin1back_00.ani";
	image_Create_doublelightningdragon(obj,doublelightningdragonsin1back_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd",speed);//??
	local doublelightningdragonsin1front_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin1front_00.ani";
	image_Create_doublelightningdragon(obj,doublelightningdragonsin1front_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd",speed);//???
	local doublelightningdragonsin1screencover_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin1screencover_00.ani";
	image_Create_doublelightningdragon(obj,doublelightningdragonsin1screencover_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd",speed);//��??��

}
	if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_doublelightningdragonsin2_body);


}


	if(state == 3)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_doublelightningdragonsin3_body);

}

	if(state == 4)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_doublelightningdragonend_body);


}


}






function onEndCurrentAni_doublelightningdragon(obj)
{



	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_doublelightningdragon, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 1){
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
	if(state == 2){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(3);
		obj.sq_AddSetStatePacket(STATE_doublelightningdragon, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 3){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(4);
		obj.sq_AddSetStatePacket(STATE_doublelightningdragon, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 4){

		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}


}



function onKeyFrameFlag_doublelightningdragon(obj,flagIndex)
{
	if(!obj)
		return false;
local state = obj.getVar("state").get_vector(0);


	if(state == 1){

	if (flagIndex == 0)
		{
		obj.sq_SetShake(obj,12,1000);//����߿��



		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,0)
		obj.sq_StartWrite();
		obj.sq_WriteDword(20);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}
	if (flagIndex == 15)
		{
		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,2)
		obj.sq_StartWrite();
		obj.sq_WriteDword(19);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}


}
	if(state == 2){

	if (flagIndex == 0)
		{
				obj.sq_SetShake(obj,12,1000);//����߿��

	local doublelightningdragonsin1screencover_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin2screencover_00.ani";
	image_Create(obj,doublelightningdragonsin1screencover_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//��?ףڣ
	local doublelightningdragonsin1screencover_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin2undercover_00.ani";
	image_Create(obj,doublelightningdragonsin1screencover_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//�ףޫ��



}
}
	if(state == 3){

	if (flagIndex == 0)
		{


	local doublelightningdragonsin3back_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin3back_00.ani";
	image_Create(obj,doublelightningdragonsin3back_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//����
	local doublelightningdragonsin3front_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin3front_00.ani";
	image_Create(obj,doublelightningdragonsin3front_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//����-2

	local doublelightningdragonsin3front_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin3screencover_00.ani";
	image_Create(obj,doublelightningdragonsin3front_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//����ߤ��
	local doublelightningdragonsin3front_00 = "character/fighter/effect/animation/doublelightningdragon/doublelightningdragonsin3undercover_00.ani";
	image_Create(obj,doublelightningdragonsin3front_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//�ף��Φ


}

	if (flagIndex == 5)
		{
		obj.sq_SetShake(obj,12,1000);//����߿��
		obj.sq_StartWrite();
		obj.sq_WriteDword(21);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}

	if (flagIndex == 15)
		{
		obj.sq_SetShake(obj,12,1000);//����߿��
		obj.sq_StartWrite();
		obj.sq_WriteDword(22);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}


	if (flagIndex == 28)
		{

		obj.sq_SetShake(obj,12,1000);//����߿��
		obj.sq_StartWrite();
		obj.sq_WriteDword(23);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}


}



return true;
}





//ENUM_DRAWLAYER_BOTTOM=�ݻ
//ENUM_DRAWLAYER_COVER=����
//ENUM_DRAWLAYER_NORMAL����


function image_Create_doublelightningdragon(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,Xpos,Ypos,Zpos,angle,sizeRate,Parent,Speed,Push_obj,SpeedRate)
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

