function checkExecutableSkill_DiabolicSlash(obj)
{
	if (!obj) return false;
	
	local isUse = obj.sq_IsUseSkill(SKILL_DIABOLICSLASH);
	
	if (isUse)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_IsEnterSkillLastKeyUnits(SKILL_DIABOLICSLASH);
		obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DiabolicSlash(obj)
{
	return true;
}

function onSetState_DiabolicSlash(obj, state, datas, isResetTimer)
{	
	local state = obj.getVar("state").get_vector(0);
	
	obj.sq_StopMove();
	
	if(state == 0)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHSTART_BODY);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHATTACK1_BODY);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 2)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHATTACK2_BODY);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 3)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHATTACK3_BODY);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 4)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHATTACK4_BODY);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 5)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHATTACK5_BODY);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
	if(state == 6)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DIABOLICSLASHEND_BODY);
		createDiabolicSlash_ReAtk(obj);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	}
}

function onEndCurrentAni_DiabolicSlash(obj)
{
	local state = obj.getVar("state").get_vector(0);
	
	if(state == 0)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
	}
	if(state == 5)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(6);
		obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
	}
	if(state == 6)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onKeyFrameFlag_DiabolicSlash(obj,flagIndex)
{
	local state = obj.getVar("state").get_vector(0);
	
	if(state == 0)
	{
		if (flagIndex == 0)
		{
			createDiabolicSlash_Front(obj);
		}
		if (flagIndex == 1)
		{
			createDiabolicSlash_Back(obj);
		}
		if (flagIndex == 2)
		{
			//`start flash`	0	0	0	
		}
	}
	if(state == 1)
	{
		if (flagIndex == 0)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk1Back(obj);
			createDiabolicSlash_Atk1Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 1)
		{
			createDiabolicSlash_Atk2Front(obj);
			
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(2);
			obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
		}
	}
	if(state == 2)
	{
		if (flagIndex == 0)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk2Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 1)
		{
			createDiabolicSlash_Atk3Front(obj);
			
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(3);
			obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
		}
	}
	if(state == 3)
	{
		if (flagIndex == 0)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk3Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 1)
		{
			createDiabolicSlash_Atk4Front(obj);
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(4);
			obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
		}
	}
	if(state == 4)
	{
		if (flagIndex == 0)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk4Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
			
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(5);
			obj.sq_AddSetStatePacket(STATE_DIABOLICSLASH, STATE_PRIORITY_USER, true);
		}
	}
	if(state == 5)
	{
		if (flagIndex == 0)
		{
			obj.sq_PlaySound("RG_DS_DIABOLICSLASH_02");
			sq_flashScreen(obj,30,120,10,102, sq_RGB(75,0,130), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}
		if (flagIndex == 1)
		{
			createDiabolicSlash_Atk5Front(obj);	
			createDiabolicSlash_Atk5Cover(obj);
			createDiabolicSlash_Atk5Bottom(obj);
			createDiabolicSlash_FinishAttack(obj);
		}
		if (flagIndex == 2)
		{
			obj.sq_SetShake(obj, 10, 400);
		}
	}
	if(state == 6)
	{
		if (flagIndex == 0)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk1Back(obj);
			createDiabolicSlash_Atk1Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 1)
		{
			createDiabolicSlash_Atk2Front(obj);
		}
		if (flagIndex == 2)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk2Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 3)
		{
			createDiabolicSlash_Atk3Front(obj);
		}
		if (flagIndex == 4)
		{
			obj.sq_SetShake(obj, 3, 60);
			createDiabolicSlash_Atk3Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 5)
		{
			createDiabolicSlash_Atk4Front(obj);
		}
		if (flagIndex == 6)
		{
			createDiabolicSlash_Atk4Cover(obj);
			createDiabolicSlash_CovoerAttack(obj);
		}
		if (flagIndex == 7)
		{
			createDiabolicSlash_Front(obj);
		}
		if (flagIndex == 8)
		{
			
		}
	}
	return true;
}

function createDiabolicSlash_CovoerAttack(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DIABOLICSLASH, STATE_DIABOLICSLASH, 0, 1.0);
	sq_createAttackObjectWithPath(obj, 
	"passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attackcover.ani",
	"passiveobject/actionobject/new/demonicswordman/attackinfo/diabolicslashattack.atk",true,atk,100,0,0,0);		
}

function createDiabolicSlash_FinishAttack(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DIABOLICSLASH, STATE_DIABOLICSLASH, 1, 1.0);
	sq_createAttackObjectWithPath(obj, 
	"passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attackcover.ani",
	"passiveobject/actionobject/new/demonicswordman/attackinfo/diabolicslashfinishattack.atk",true,atk,100,0,0,0);		
}

function createDiabolicSlash_ReAtk(obj)
{
	local ani = sq_CreateAnimation("","character/swordman/effect/animation/diabolicslash_ds/diabolicslashreattack_body.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Front(obj)
{
	local ani = sq_CreateAnimation("","character/swordman/effect/animation/diabolicslash_ds/startfront_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Back(obj)
{
	local ani = sq_CreateAnimation("","character/swordman/effect/animation/diabolicslash_ds/startback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk1Back(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack1back_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk1Cover(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack1cover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk2Front(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack2front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk2Cover(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack2cover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk3Front(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack3front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk3Cover(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack3cover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk4Front(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack4front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk4Cover(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack4cover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk5Front(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack5front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk5Cover(obj)
{
	local ani = sq_CreateAnimation("","passiveobject/actionobject/new/demonicswordman/animation/diabolicslash_ds/attack5cover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}

function createDiabolicSlash_Atk5Bottom(obj)
{
	local ani = sq_CreateAnimation("","character/swordman/effect/animation/diabolicslash_ds/attack5bottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}
