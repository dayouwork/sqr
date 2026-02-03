function checkExecutableSkill_exticion(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_exticion);

	if (isUse) {
//	dofile("test4.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();

	obj.getVar("exticionpos").clear_vector();
	obj.getVar("exticionpos").push_vector(posX);
	obj.getVar("exticionpos").push_vector(posY);
	obj.getVar("exticionpos").push_vector(posZ);
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);

	sq_flashScreen(obj, 0, 6000, 500, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

		obj.sq_AddSetStatePacket(STATE_exticion , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_exticion(obj)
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


function onSetState_exticion(obj, state, datas, isResetTimer)
{	
	if(!obj) return;


local state = obj.getVar("state").get_vector(0);
	if(state == 0)
	{
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionstart_body);
}

	if(state == 1)
	{
obj.sq_StopMove();
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionsin1_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 2)
	{
obj.sq_StopMove();
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionsin2_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 3)
	{
obj.sq_StopMove();
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionsin3_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
	if(state == 4)
	{
obj.sq_StopMove();
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionsin4_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}

	if(state == 5)
	{
obj.sq_StopMove();
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionprecenciastart_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}

	if(state == 6)
	{
obj.sq_StopMove();
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_exticionend_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
}
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}

//CUSTOM_ANI_exticionstart_body <- 156
//CUSTOM_ANI_exticionsin1_body <- 157 
//CUSTOM_ANI_exticionsin2_body <- 158 
//CUSTOM_ANI_exticionsin3_body <- 159 
//CUSTOM_ANI_exticionsin4_body <- 160 
//CUSTOM_ANI_exticionprecenciastart_body <- 161 
//CUSTOM_ANI_exticionend_body <- 162 




function onEndCurrentAni_exticion(obj)
{


	local state = obj.getVar("state").get_vector(0);
	if(state == 0){

		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_exticion, STATE_PRIORITY_IGNORE_FORCE, true);
}
	if(state == 1){

		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(2);
		obj.sq_AddSetStatePacket(STATE_exticion, STATE_PRIORITY_IGNORE_FORCE, true);
}
	if(state == 2){

		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(3);
		obj.sq_AddSetStatePacket(STATE_exticion, STATE_PRIORITY_IGNORE_FORCE, true);
}
	if(state == 3){

		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(4);
		obj.sq_AddSetStatePacket(STATE_exticion, STATE_PRIORITY_IGNORE_FORCE, true);
}
	if(state == 4){

		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(5);
		obj.sq_AddSetStatePacket(STATE_exticion, STATE_PRIORITY_IGNORE_FORCE, true);
}
	if(state == 5){

		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(6);
		obj.sq_AddSetStatePacket(STATE_exticion, STATE_PRIORITY_IGNORE_FORCE, true);
}
	if(state == 6){

 obj.setObjectHeight( -1);//??????
	local srcX = obj.getVar("exticionpos").get_vector(0);
	local srcY = obj.getVar("exticionpos").get_vector(1);
	local srcZ = obj.getVar("exticionpos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);

		local exticionsin4undercover_00 = "character/mage/effect/animation/exticion/exticionstartback_00.ani";
		image_Create(obj,exticionsin4undercover_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//??????
		local exticionstartbottom_00 = "character/mage/effect/animation/exticion/exticionstartfront_00.ani";
		image_Create(obj,exticionstartbottom_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//??????
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
}

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
}



function onKeyFrameFlag_exticion(obj,flagIndex)
{
	if(!obj)
		return false;
	local state = obj.getVar("state").get_vector(0);

			local Ex = -45;
			if (obj.getDirection() == 0) 
			{
				Ex = 45;
			}
	if(state == 0){

	if (flagIndex == 0)
		{
		local exticionendscreencover_00 = "character/mage/effect/animation/exticion/exticionendscreencover_00.ani";
		image_Create(obj,exticionendscreencover_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//
		local exticionback_00 = "character/mage/effect/animation/exticion/exticionback_00.ani";
		image_Create(obj,exticionback_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//
		local exticionendfront_00 = "character/mage/effect/animation/exticion/exticionendfront_00.ani";
		image_Create(obj,exticionendfront_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//
		local exticionsin1back_00 = "character/mage/effect/animation/exticion/exticionsin1back_00.ani";
		image_Create(obj,exticionsin1back_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//
			obj.sq_SetShake(obj,12,1000);//???????
		local exticionsin1front_00 = "character/mage/effect/animation/exticion/exticionsin1front_00.ani";
		image_Create(obj,exticionsin1front_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//???????
//		local hit =obj.sq_GetIntData(SKILL_cosmiccalamity,1)
		obj.sq_StartWrite();
		obj.sq_WriteDword(10);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);









//

//		local exticionsin4undercover_00 = "character/mage/effect/animation/exticion/exticionsin4undercover_00.ani";
//		image_Create(obj,exticionsin4undercover_00,ENUM_DRAWLAYER_COVER,Ex,100,0,0,100,0,100,"3rd");//???

//		local exticionsin4undercover_00 = "character/mage/effect/animation/exticion/exticionstartback_00.ani";
//		image_Create(obj,exticionsin4undercover_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//??????
//		local exticionstartbottom_00 = "character/mage/effect/animation/exticion/exticionstartfront_00.ani";
//		image_Create(obj,exticionstartbottom_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//??????




//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	obj.sq_SetShake(obj,12,1000);//???????
//			obj.sq_StartWrite();
//		obj.sq_WriteDword(9);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);

//

		}

}
	if(state == 1){
	if (flagIndex == 4)
		{
			obj.sq_StartWrite();
		obj.sq_WriteDword(10);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
		}
	if (flagIndex == 10)
		{
			obj.sq_StartWrite();
		obj.sq_WriteDword(10);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
		}

	if (flagIndex == 20)
		{
			obj.sq_StartWrite();
		obj.sq_WriteDword(10);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
		}
}
	if(state == 2){

	if (flagIndex == 0)
		{
			obj.sq_SetShake(obj,12,1000);//???????
		local exticionsin1front_00 = "character/mage/effect/animation/exticion/exticionsin2screencover_00.ani";
		image_Create(obj,exticionsin1front_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//??????
		local hit =obj.sq_GetIntData(SKILL_exticion,2)
		obj.sq_StartWrite();
		obj.sq_WriteDword(11);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
				local exticionsin2front_00 = "character/mage/effect/animation/exticion/exticionsin2front_00.ani";
		image_Create(obj,exticionsin2front_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//?????
				obj.sq_StartWrite();
		obj.sq_WriteDword(12);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
		local exticionsin2bottom_00 = "character/mage/effect/animation/exticion/exticionsin2bottom_00.ani";
		image_Create(obj,exticionsin2bottom_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//??????-????
		local exticionsin1undercover_00 = "character/mage/effect/animation/exticion/exticionsin2back_00.ani";
		image_Create(obj,exticionsin1undercover_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//??????

//
//

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	obj.sq_SetShake(obj,12,1000);//???????
//			obj.sq_StartWrite();
//		obj.sq_WriteDword(9);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);

//

		}


}

	if(state == 3){

	if (flagIndex == 0)
		{
	obj.sq_SetShake(obj,12,1000);//???????
		local exticionsin1front_00 = "character/mage/effect/animation/exticion/exticionsin3front_00.ani";
		image_Create(obj,exticionsin1front_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//?????????
		obj.sq_StartWrite();
		obj.sq_WriteDword(13);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
		local exticionstartbottom_00 = "character/mage/effect/animation/exticion/exticionstartbottom_00.ani";
		image_Create(obj,exticionstartbottom_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//????????
//
//


//			obj.sq_StartWrite();
//		obj.sq_WriteDword(9);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);

//

		}
	if (flagIndex == 1)
		{
				local mage_elementalmaster_neo = "etc/ultimateskillani/mage_battlemage_neo.ani";
				image_Create(obj,mage_elementalmaster_neo,ENUM_DRAWLAYER_COVER,-500,-480,0,0,100,0,100,"3rd");//?????
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}
	if (flagIndex == 6)
		{
		local exticionsin3screencover_00 = "character/mage/effect/animation/exticion/exticionsin3screencover_00.ani";
		image_Create(obj,exticionsin3screencover_00,ENUM_DRAWLAYER_BOTTOM,Ex,0,0,0,100,0,100,"3rd");//???????

		local exticionsin3screencover_00 = "character/mage/effect/animation/exticion/exticionsin3undercover_00.ani";
		image_Create(obj,exticionsin3screencover_00,ENUM_DRAWLAYER_BOTTOM,Ex,0,0,0,100,0,100,"3rd");//???????-2
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}


	if (flagIndex == 15)
		{

		obj.sq_SendCreatePassiveObjectPacket(99129, 0, 20, -60, 1);

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	obj.sq_SetShake(obj,12,1000);//???????
//			obj.sq_StartWrite();
//		obj.sq_WriteDword(9);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);

//

		}
}




	if(state == 4){

	if (flagIndex == 7)
		{
	obj.sq_SetShake(obj,12,1000);//???????
		local hit =obj.sq_GetIntData(SKILL_exticion,4)
		obj.sq_StartWrite();
		obj.sq_WriteDword(14);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
		local exticionsin4screencover_00 = "character/mage/effect/animation/exticion/exticionsin4screencover_00.ani";
		image_Create(obj,exticionsin4screencover_00,ENUM_DRAWLAYER_COVER,Ex,0,0,0,100,1,100,"3rd");//???????-3


//
//

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

//			obj.sq_StartWrite();
//		obj.sq_WriteDword(9);	// id
//		obj.sq_WriteDword(0);	// hit
//		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);

//

		}
	if (flagIndex == 12)
		{

		}
}


		return true;

}




