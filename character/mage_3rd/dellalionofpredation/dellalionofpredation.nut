

function checkExecutableSkill_dellalionofpredation(obj)  
{

	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_dellalionofpredation);

	if (isUse) {
//dofile("test2.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("dellalionofpredationpos").clear_vector();
	obj.getVar("dellalionofpredationpos").push_vector(posX);
	obj.getVar("dellalionofpredationpos").push_vector(posY);
	obj.getVar("dellalionofpredationpos").push_vector(posZ);
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_AddSetStatePacket(STATE_dellalionofpredation , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_dellalionofpredation(obj)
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


function onSetState_dellalionofpredation(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
local state = obj.getVar("state").get_vector(0);
//obj.setSkillSubState(substate);

	if(state == 0)
	{
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_dellalionofpredationstart_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);

	}
	else if(state == 1)
	{
obj.setObjectHeight(1000);//????
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_dellalionofpredationattack_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(480, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(460, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);



	}

//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}





function onEndCurrentAni_dellalionofpredation(obj)
{
	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_dellalionofpredation, STATE_PRIORITY_IGNORE_FORCE, true);
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}

	if(state == 1)
	{
obj.setObjectHeight( -1);//??????
	local srcX = obj.getVar("dellalionofpredationpos").get_vector(0);
	local srcY = obj.getVar("dellalionofpredationpos").get_vector(1);
	local srcZ = obj.getVar("dellalionofpredationpos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);
	}

}


function onKeyFrameFlag_dellalionofpredation(obj,flagIndex)
{
	local state = obj.getVar("state").get_vector(0);
	

	
	if(state == 1)
	{

	if (flagIndex == 0)
		{

//
//
local dellalionofpredationattackbackground_00 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationattackbackground_00.ani";
			image_Create(obj,dellalionofpredationattackbackground_00,ENUM_DRAWLAYER_BOTTOM,0,140,0,0,100,0,100,"noto5");//??????


local dellalionofpredationattackbottom_03 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationattackbottom_03.ani";
			image_Create(obj,dellalionofpredationattackbottom_03,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//????????
//	obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
local dellalionofpredationpartybottom_02 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationpartybottom_02.ani";
image_Create(obj,dellalionofpredationpartybottom_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//??????????

//local dellalionofpredationstart_01 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationstart_01.ani";
//image_Create(obj,dellalionofpredationstart_01,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//???
local dellalionofpredationteleport_00 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationteleport_00.ani";
image_Create(obj,dellalionofpredationteleport_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//???????

local dellalionofpredationattack_00 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationattack_00.ani";
			image_Create(obj,dellalionofpredationattack_00,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"noto5");//???????

local dellalionofpredationteleportbottom_00 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationteleportbottom_00.ani";
image_Create(obj,dellalionofpredationteleportbottom_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"noto5");//????????
local dellalionofpredationattackcover_00 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationattackcover_00.ani";
image_Create(obj,dellalionofpredationattackcover_00,ENUM_DRAWLAYER_COVER,0,60,0,0,100,0,100,"noto5");//???????





		}

		if (flagIndex == 40)
		{

		local mage_elementalmaster_neo = "etc/ultimateskillani/mage_summoner_neo.ani";
		image_Create(obj,mage_elementalmaster_neo,ENUM_DRAWLAYER_COVER,-560,-480,0,0,100,0,100,"3rd");//?????

}
		if (flagIndex == 10)
		{

		obj.sq_SetShake(obj,12,1000);//?????????
		obj.sq_StartWrite();
		obj.sq_WriteDword(6);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}

		if (flagIndex == 75)
		{
		obj.sq_SetShake(obj,12,1000);//??????
		obj.sq_StartWrite();
		obj.sq_WriteDword(7);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}
		if (flagIndex == 100)
		{
		obj.sq_SetShake(obj,12,1000);//?????
		obj.sq_StartWrite();
		obj.sq_WriteDword(8);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 20, -60, 1);
}
		if (flagIndex == 101)
		{

		obj.sq_SetShake(obj,12,80);//?_??
local dellalionofpredationendscreen_00 ="character/mage/effect/animation/dellalionofpredation/dellalionofpredationendscreen_00.ani";
image_Create(obj,dellalionofpredationendscreen_00,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"noto5");//????????

}


	}

	return true;
}



