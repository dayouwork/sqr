

function checkExecutableSkill_arsmagna(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_arsmagna);

	if (isUse) {
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(0);
	obj.getVar("arsmagnapos").clear_vector();
	obj.getVar("arsmagnapos").push_vector(posX);
	obj.getVar("arsmagnapos").push_vector(posY);
	obj.getVar("arsmagnapos").push_vector(posZ);
	sq_flashScreen(obj, 0, 6000, 500, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

		obj.sq_AddSetStatePacket(STATE_arsmagna , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_arsmagna(obj)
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


function onSetState_arsmagna(obj, state, datas, isResetTimer)
{	
	if(!obj) return;


local state = obj.getVar("state").get_vector(0);

	if(state == 0)
	{
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_arsmagnaready_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 1)
	{
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_arsmagnastart_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_arsmagnad_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 3)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_arsmagnac_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 4)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_arsmagnadrop_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 5)
	{

	obj.sq_SetCurrentAnimation(CUSTOM_ANI_arsmagnaend_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}





function onEndCurrentAni_arsmagna(obj)
{

	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_arsmagna, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 1){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(2);
		obj.sq_AddSetStatePacket(STATE_arsmagna, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 2){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(3);
		obj.sq_AddSetStatePacket(STATE_arsmagna, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 3){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(4);
		obj.sq_AddSetStatePacket(STATE_arsmagna, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 4){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(5);
		obj.sq_AddSetStatePacket(STATE_arsmagna, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 5){
 obj.setObjectHeight( -1);//??????
	local arsmagnaend_01 = "character/mage/effect/animation/arsmagna/end/arsmagnaend_01.ani";
	image_Create(obj,arsmagnaend_01,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//???
	local srcX = obj.getVar("arsmagnapos").get_vector(0);
	local srcY = obj.getVar("arsmagnapos").get_vector(1);
	local srcZ = obj.getVar("arsmagnapos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
}



function onKeyFrameFlag_arsmagna(obj,flagIndex)
{
	if(!obj)
		return false;
	local state = obj.getVar("state").get_vector(0);


			local Ex = -45;
			if (obj.getDirection() == 0) 
			{
				Ex = 45;
			}
	if(state == 2){
	if (flagIndex == 0)
		{
		obj.sq_SetShake(obj,12,1000);//???????
	local jackohalloweenappear_jackohalloween_02 = "character/mage/effect/animation/arsmagna/attack/arsmagnaa_back1_01.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//??????
//		local hit =obj.sq_GetIntData(SKILL_jackohalloween,0)
		obj.sq_StartWrite();
		obj.sq_WriteDword(16);	// id
		obj.sq_WriteDword(8);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}









	if (flagIndex == 25)
		{

	obj.sq_SetShake(obj,12,1000);//???????
	local arsmagnaa_body = "character/mage/animation/arsmagnab_body.ani";
	image_Create(obj,arsmagnaa_body,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//?????
//	local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/mage1/animation/jackohalloween/jackohalloweenready.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//???????????


		}

	if (flagIndex == 27)
		{


 		local mage_witch_neo = "etc/ultimateskillani/mage_witch_neo.ani";
		image_Create(obj,mage_witch_neo,ENUM_DRAWLAYER_COVER,-500,-480,0,0,100,0,100,"3rd");//?????

		}


}

	if(state == 3){

	if (flagIndex == 0)
		{
 


//
obj.sq_SetShake(obj,12,1000);//???????
//		local hit =obj.sq_GetIntData(SKILL_jackohalloween,0)
		obj.sq_StartWrite();
		obj.sq_WriteDword(17);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
	local arsmagnaa_body = "character/mage/effect/animation/arsmagna/attack/arsmagnac_back_00.ani";
	image_Create(obj,arsmagnaa_body,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//???????


	local arsmagnac_front_21 = "character/mage/effect/animation/arsmagna/attack/arsmagnac_front_21.ani";
	image_Create(obj,arsmagnac_front_21,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//???????



	local arsmagnacbottomb_00 = "character/mage/effect/animation/arsmagna/attack/arsmagnacbottomb_00.ani";
	image_Create(obj,arsmagnacbottomb_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//???????


	local arsmagnacbottomb_00 = "character/mage/effect/animation/arsmagna/attack/arsmagnacforeground_00.ani";
	image_Create(obj,arsmagnacbottomb_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//???????




//


//	local exticionendscreencover_00 = "passiveobject/character/mage1/animation/jackohalloween/magma/jackohalloweenlava_loop.ani";
//	image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//??????????






//	local atk = obj.sq_GetBonusRateWithPassive(SKILL_jackohalloween , STATE_jackohalloween, 0, 1.0);
//	sq_createAttackObjectWithPath(obj, "passiveobject/character/mage1/animation/jackohalloween/magma/jackohalloweenlava_loop.ani", "passiveobject/character/mage1/attackinfo/jackohalloween.atk",true,atk,0,0,0,1);		

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
//	obj.sq_SetShake(obj,12,1000);//???????


//

		}

}

	if(state == 4){

	if (flagIndex == 0)
		{
		obj.sq_SetShake(obj,12,1000);//???????
		local hit =obj.sq_GetIntData(SKILL_arsmagna,1)
		obj.sq_StartWrite();
		obj.sq_WriteDword(18);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);

			local arsmagnaendfront_00 = "passiveobject/character/mage1/animation/arsmagna/arsmagnaendfront_00.ani";
	image_Create(obj,arsmagnaendfront_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//???????

 }
 }

	return true;
}





