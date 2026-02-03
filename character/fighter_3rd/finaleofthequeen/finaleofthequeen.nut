function checkExecutableSkill_finaleofthequeen(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_finaleofthequeen);

	if (isUse) {
//	dofile("test27.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(0);
	obj.getVar("finaleofthequeenpos").clear_vector();
	obj.getVar("finaleofthequeenpos").push_vector(posX);
	obj.getVar("finaleofthequeenpos").push_vector(posY);
	obj.getVar("finaleofthequeenpos").push_vector(posZ);
	sq_flashScreen(obj, 0, 6000, 500, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

		obj.sq_AddSetStatePacket(STATE_finaleofthequeen , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_finaleofthequeen(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	

	if (state == STATE_STAND)
		return true;
	if (state == STATE_JUMP)
		return true;
	if(state == STATE_ATTACK)
	return true;

	return true;
}


function onSetState_finaleofthequeen(obj, state, datas, isResetTimer)
{	
	if(!obj) return;

local state = obj.getVar("state").get_vector(0);

	if(state == 0)
	{

obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_finaleofthequeenstartair_neograppler);

}
	if(state == 1)
	{
obj.setObjectHeight(1000);//????
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_finaleofthequeenphase1front_neograppler);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(380, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(360, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);

}



	if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_finaleofthequeenphase2front_neograppler);

}

	if(state == 3)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_finaleofthequeenphase3front_neograppler);


}
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}




function onAttack_finaleofthequeen(obj, damager, boundingBox, isStuck)//����̪����Ӥ��

{
	if(!obj)
		return false;
	local state = obj.getVar("state").get_vector(0);

	if(state == 0)//����� 1 ��̪����Ӥ���� ݾʥAP����
	{
if(obj.getVar("isAtk").getBool(0) == false)
 obj.getVar("isAtk").setBool(0 , true);
			obj.sq_SetShake(obj,5,120);//����
		damager.setCurrentDirection(sq_GetDirection(obj));
		local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, SKILL_shiningwingsflap, false,
		"character/fighter/shiningwingsflap/ap_shiningwingsflap.nut", true);//����AP���������
		if(masterAppendage) //��Ө��AP��Ӥ�ȣ���ۡ����
		{
			masterAppendage.sq_SetValidTime(6000);
			sq_MoveToAppendageForce(damager, obj, obj, 100, 0, 0, 150, true, masterAppendage);
		}
	
	}
	if(state == 3)
	{
		damager.setCurrentDirection(sq_GetOppositeDirection(obj.getDirection()));
		if(damager)//��Ө��߿��������
		CNSquirrelAppendage.sq_RemoveAppendage(damager, "character/fighter/shiningwingsflap/ap_shiningwingsflap.nut");

	}
}

function onEndCurrentAni_finaleofthequeen(obj)
{



	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_finaleofthequeen, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 1){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(2);
		obj.sq_AddSetStatePacket(STATE_finaleofthequeen, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 2){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(3);
		obj.sq_AddSetStatePacket(STATE_finaleofthequeen, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 3){
 obj.setObjectHeight( -1);//??????
	local srcX = obj.getVar("finaleofthequeenpos").get_vector(0);
	local srcY = obj.getVar("finaleofthequeenpos").get_vector(1);
	local srcZ = obj.getVar("finaleofthequeenpos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}


}



function onKeyFrameFlag_finaleofthequeen(obj,flagIndex)
{
	if(!obj)
		return false;
local state = obj.getVar("state").get_vector(0);

	if(state == 0){


	if (flagIndex == 0)
		{

			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase1/phase1front/finaleofthequeenphase1front_94_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����	

	obj.sq_SetShake(obj,12,1000);//����߿��



	
////		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,0)
		obj.sq_StartWrite();
		obj.sq_WriteDword(37);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
}
	
	if (flagIndex == 7)
		{

			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase1/phase1back/finaleofthequeenphase1backgounds_10_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����	

			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase1/phase1front/finaleofthequeenphase1front_93.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//����	

		obj.sq_StartWrite();
		obj.sq_WriteDword(38);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
	obj.sq_SetShake(obj,12,1000);//����߿��

////		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,0)
//		obj.sq_StartWrite();
//		obj.sq_WriteDword(29);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
}



}

	if(state == 1){


	if (flagIndex == 0)
		{


//	local snakechaosreadycback_00 = "character/fighter/effect/animation/painkiller/ready/painkillerreadyfront_00.ani";
//	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����
//	local snakechaosreadycback_00 = "character/fighter/effect/animation/snakechaos/ready/snakechaosreadycfront_01.ani";
//	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����
//
//				local doublelightningdragonsin3back_00 = "etc/ultimateskillani/fighter_streetfighter_neo_00.ani";
//		image_Create(obj,doublelightningdragonsin3back_00,ENUM_DRAWLAYER_COVER,-460,-380,0,0,100,0,100,"3rd");//߲?ء��
//
//		obj.sq_StartWrite();
//		obj.sq_WriteDword(31);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);

	}
	if (flagIndex == 5)
		{
				local snakechaosreadycback_00 = "passiveobject/character/fighter/animation/finaleofthequeen/stun/finaleofthequeenstun_87.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//����	
//		obj.sq_StartWrite();
//		obj.sq_WriteDword(32);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
		obj.sq_StartWrite();
		obj.sq_WriteDword(39);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
	obj.sq_SetShake(obj,12,1000);//����߿��


	}

	if (flagIndex == 55)
		{

				local doublelightningdragonsin3back_00 = "etc/ultimateskillani/fighter_grappler_neo.ani";
		image_Create(obj,doublelightningdragonsin3back_00,ENUM_DRAWLAYER_COVER,-460,-380,0,0,100,0,100,"3rd");//߲?ء��
	}

	}
		if(state == 2){


	if (flagIndex == 0)
		{
		obj.sq_StartWrite();
		obj.sq_WriteDword(40);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase2/phase2back/finaleofthequeenphase2back_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����	

			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase2/phase2front/finaleofthequeenphase2front_112.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����	
				local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase3/phase3back/finaleofthequeenphase3backgrounds_00_01.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����	
	obj.sq_SetShake(obj,12,1000);//����߿��

	}


	}

			if(state == 3){
	if (flagIndex == 0)
		{



			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase3/phase3cover/finaleofthequeenphase3coverlayer_144.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,1,100,"3rd");//����	

			local snakechaosreadycback_00 = "character/fighter/effect/animation/finaleofthequeen/phase3/phase3front/finaleofthequeenphase3front_43.ani";
	image_Create(obj,snakechaosreadycback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,1,100,"3rd");//����	
		obj.sq_StartWrite();
		obj.sq_WriteDword(41);	// id
		obj.sq_WriteDword(6);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
			obj.sq_SetShake(obj,12,1000);//����߿��

	}
	if (flagIndex == 5)
		{







	}



	}

return true;
}





