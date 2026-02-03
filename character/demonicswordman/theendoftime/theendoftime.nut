function checkExecutableSkill_TheEndOfTime(obj)
{
	if (!obj) return false;
	
	local isUse = obj.sq_IsUseSkill(SKILL_THEENDOFTIME);
	
	if (isUse)
	{
	//dofile("test7.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("chainawakeningskillpos").clear_vector();
	obj.getVar("chainawakeningskillpos").push_vector(posX);
	obj.getVar("chainawakeningskillpos").push_vector(posY);
	obj.getVar("chainawakeningskillpos").push_vector(posZ);
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_IsEnterSkillLastKeyUnits(SKILL_THEENDOFTIME);
		obj.sq_AddSetStatePacket(STATE_THEENDOFTIME, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TheEndOfTime(obj)
{
	return true;
}


function onSetState_TheEndOfTime(obj, state, datas, isResetTimer)
{	
	local state = obj.getVar("state").get_vector(0);
	
	obj.sq_StopMove();
	
	if(state == 0)
	{
		local objectManager = obj.getObjectManager();
		local xPos = objectManager.getFieldXPos(380, ENUM_DRAWLAYER_NORMAL);
		local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);
		obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_THEENDOFTHETIMEBODY_00);
		obj.sq_ZStop();
		
		createTheEndOfTime_Body(obj);
		createTheEndOfTime_Aura(obj);
		createTheEndOfTime_Sword(obj);
	}
}

function onEndCurrentAni_TheEndOfTime(obj)
{
	local state = obj.getVar("state").get_vector(0);
	
	if(state == 0)
	{
		obj.sq_SetCurrentPos(obj, obj.getXPos(), obj.getYPos(), 0);
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	local srcX = obj.getVar("chainawakeningskillpos").get_vector(0);
	local srcY = obj.getVar("chainawakeningskillpos").get_vector(1);
	local srcZ = obj.getVar("chainawakeningskillpos").get_vector(2);
	obj.sq_SetCurrentPos(obj, srcX, srcY, srcZ);
	}
}
function onKeyFrameFlag_TheEndOfTime(obj,flagIndex)
{
	if(!obj) return;
	
	local state = obj.getVar("state").get_vector(0);
	
	if(state == 0)
	{
		if (flagIndex == 0)
		{
			obj.sq_PlaySound("RG_DS_THEENDOFTIME_01");
			
			createTheEndOfTime_Back(obj);
			createTheEndOfTime_Front(obj);
		}
		if (flagIndex == 1)
		{
			createTheEndOfTime_Cover(obj);
		}
		if (flagIndex == 2)
		{
			createTheEndOfTime_BG(obj);
		obj.sq_SendCreatePassiveObjectPacket(99130, 0, 0, 0, 0);
		}
		if (flagIndex == 3)
		{
		createDemonicSwordman_Neo(obj, -550, 50, 0);
		}
		if (flagIndex == 4)
		{
			obj.sq_SetShake(obj, 2, 720);
		}
		if (flagIndex == 7)
		{
			obj.sq_SetShake(obj, 3, 120);

		}
		if (flagIndex == 9)
		{
			obj.sq_SetShake(obj, 40, 550);
		obj.sq_SendCreatePassiveObjectPacket(99129, 0, 0, 400, 0);
		}
		if (flagIndex == 10)
		{
			obj.sq_SendCreatePassiveObjectPacket(99129, 0, 0, 400, 0);
		}
		if (flagIndex == 11)
		{
			obj.sq_SendCreatePassiveObjectPacket(99129, 0, 0, 400, 0);
		}
		if (flagIndex == 13)
		{
			createTheEndOfTime_Attack(obj);
			createTheEndOfTime_FinalCover(obj);

		}
	}
	return true;
}


function createTheEndOfTime_Attack(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_THEENDOFTIME, STATE_THEENDOFTIME, 0, 1.0);
	sq_createAttackObjectWithPath(obj, 
	"passiveobject/actionobject/new/demonicswordman/animation/theendoftime/theendoftime.ani",
	"passiveobject/actionobject/new/demonicswordman/attackinfo/theendoftime.atk",true,atk,-5000,-5000,0,-800);		
}

function createTheEndOfTime_Body(obj)
{
	local ani = sq_CreateAnimation("","character/swordman/effect/animation/theendofthetime/theendofthetime_body.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}


function createTheEndOfTime_Aura(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/theendofthetimeaura_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}

function createTheEndOfTime_Sword(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/theendofthetimebodysword_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}

function createTheEndOfTime_Back(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/back/theendofthetimeback_16.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}

function createTheEndOfTime_Front(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/front/theendofthetimefront_47.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}

function createTheEndOfTime_BG(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/bg/theendofthetimebg_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_BOTTOM);
	local yPos = objectManager.getFieldYPos(520, 0, ENUM_DRAWLAYER_BOTTOM);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}

function createTheEndOfTime_Cover(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/cover/theendofthetimecover_60.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(480, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}

function createTheEndOfTime_FinalCover(obj)
{
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/theendofthetime/finalcover/theendofthetimefinalcover_96.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 0, false);
}


function createDemonicSwordman_Neo(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("", "passiveobject/actionobject/new/demonicswordman/animation/theendoftime/demonicswordman_neo.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT );
	pooledObj.setCurrentPos(obj.getXPos() + disX,obj.getYPos() + disY,obj.getZPos() + disZ);//
	sq_AddObject(obj,pooledObj,2,false);
}
