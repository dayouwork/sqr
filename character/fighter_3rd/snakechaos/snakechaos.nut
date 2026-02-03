function checkExecutableSkill_snakechaos(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_snakechaos);

	if (isUse) {
//	dofile("test25.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(0);
	obj.getVar("snakechaospos").clear_vector();
	obj.getVar("snakechaospos").push_vector(posX);
	obj.getVar("snakechaospos").push_vector(posY);
	obj.getVar("snakechaospos").push_vector(posZ);
	sq_flashScreen(obj, 0, 6000, 500, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

		obj.sq_AddSetStatePacket(STATE_snakechaos , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_snakechaos(obj)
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


function onSetState_snakechaos(obj, state, datas, isResetTimer)
{	
	if(!obj) return;

local state = obj.getVar("state").get_vector(0);

	if(state == 0)
	{

obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_snakechaosstarta_body);

}
	if(state == 1)
	{
obj.setObjectHeight(1000);//????
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_snakechaosreadya_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(380, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(360, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);

}
	if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_snakechaosattacka_body);


}





//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}






function onEndCurrentAni_snakechaos(obj)
{



	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_snakechaos, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 1){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(2);
		obj.sq_AddSetStatePacket(STATE_snakechaos, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 2){
 obj.setObjectHeight( -1);//??????
	local srcX = obj.getVar("snakechaospos").get_vector(0);
	local srcY = obj.getVar("snakechaospos").get_vector(1);
	local srcZ = obj.getVar("snakechaospos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}


}



function onKeyFrameFlag_snakechaos(obj,flagIndex)
{
	if(!obj)
		return false;
local state = obj.getVar("state").get_vector(0);


	if(state == 0){


	if (flagIndex == 0)
		{

			local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/ready/snakechaosreadycback_00.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����
	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/ready/snakechaosreadycfront_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����
			local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/snakechaos/start/snakechaosstartaground_00.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//ޫף

				local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/snakechaos/start/snakechaoshiteffect_00.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//ޫף
////		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,0)
		obj.sq_StartWrite();
		obj.sq_WriteDword(29);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
}
	if (flagIndex == 10)
		{
//				obj.sq_SendCreatePassiveObjectPacket(243161, 0, 120, 1, 0);
//		obj.sq_SetShake(obj,12,1000);//???????
////		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,0)
//		obj.sq_StartWrite();
//		obj.sq_WriteDword(25);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);






	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/snakechaos/start/snakechaosstartaback_01.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//ޫף



		obj.sq_StartWrite();
		obj.sq_WriteDword(30);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
	

}
	if (flagIndex == 38)
		{
//	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/lightningshift/lightningshifthiteffect03_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//�������
//	obj.sq_SetShake(obj,20,100);//???????
//	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/lightningshift/lightningshifthiteffect01_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//�������

	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/snakechaos/start/snakechaosstartafront_00.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//����
				local level = sq_GetSkillLevel(obj, SKILL_snakechaos);
			local hit = sq_GetLevelData(obj, SKILL_snakechaos, 7, level);
		obj.sq_StartWrite();
		obj.sq_WriteDword(33);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
	
}

}

	if(state == 1){


	if (flagIndex == 0)
		{


	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/ready/snakechaosreadycback_00.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����
	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/ready/snakechaosreadycfront_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����

				local doublelightningdragonsin3back_00 = "etc/ultimateskillani/fighter_streetfighter_neo_00.ani";
		image_Create(obj,doublelightningdragonsin3back_00,ENUM_DRAWLAYER_COVER,-460,-380,0,0,100,0,100,"3rd");//߲?ء��

		obj.sq_StartWrite();
		obj.sq_WriteDword(31);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);

	}
	if (flagIndex == 1)
		{

		obj.sq_StartWrite();
		obj.sq_WriteDword(32);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);


	}

	}
		if(state == 2){


	if (flagIndex == 0)
		{


	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackablackscreen.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����
	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/ready/snakechaosreadycfront_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����

	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackaground_00.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����

	local snakechaosattackbfront_01 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackbfront_01.ani";
	image_Create(obj,snakechaosattackbfront_01,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����



	local snakechaosattackaground_00 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackaground_00.ani";
	image_Create(obj,snakechaosattackaground_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����

				obj.sq_SendCreatePassiveObjectPacket(99129, 0, 120, 1, 0);

	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackafront_24.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_COVER,0,1100,0,0,80,0,100,"3rd");//����


	}
	if (flagIndex == 10)
		{
	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackafront_24.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_NORMAL,0,0,0,0,100,0,100,"3rd");//����
		obj.sq_StartWrite();
		obj.sq_WriteDword(34);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
	}

	if (flagIndex == 45)
		{
//	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/attack/snakechaosattackafront_24.ani";
//	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_NORMAL,0,0,0,0,100,0,100,"3rd");//����
		obj.sq_StartWrite();
		obj.sq_WriteDword(34);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
	}
	}

return true;
}





//ENUM_DRAWLAYER_BOTTOM=??
//ENUM_DRAWLAYER_COVER=????
//ENUM_DRAWLAYER_NORMAL????

