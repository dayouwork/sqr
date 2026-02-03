function checkExecutableSkill_OrbitalDisaster(obj)
{

		local isUseSkill = obj.sq_IsUseSkill(SKILL_ORBITAL_DISASTER);
		if (isUseSkill)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}


function checkCommandEnable_OrbitalDisaster(obj)
{

		return true;

}


function onSetState_OrbitalDisaster(obj, state, datas, isResetTimer)
{


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	local ani = null;
	local skilllevel = sq_GetSkillLevel(obj, SKILL_ORBITAL_DISASTER);
	local isMyControlObject = obj.sq_IsMyControlObject();

		if(substate == 0)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_ORBITAL_DISASTER_START);
		createOrbitalDisaster_Start(obj ,0 ,1 ,0);
		}else if(substate == 1 && isMyControlObject)
		{
		ani = obj.getVar().GetAnimationMap("OrbitalDisaster1", "character/gunner/animation/orbitaldisastersin1_body.ani"); 
		obj.setCurrentAnimation(ani);
		createOrbitalDisaster_Body_One(obj);
		}else if(substate == 2 && isMyControlObject)
		{
		ani = obj.getVar().GetAnimationMap("OrbitalDisaster2", "character/gunner/animation/orbitaldisastersin2_body.ani"); 
		obj.setCurrentAnimation(ani);
		createOrbitalDisaster_Body_Two(obj);
		}else if(substate == 3 && isMyControlObject)
		{
		ani = obj.getVar().GetAnimationMap("OrbitalDisaster3", "character/gunner/animation/orbitaldisastersin3_body.ani"); 
		obj.setCurrentAnimation(ani);
createOrbitalDisaster_Body_Three_BackGround(obj);
createOrbitalDisaster_Body_Three_Front(obj);
createOrbitalDisaster_Body_Three_Position(obj);

		}else if(substate == 4 && isMyControlObject)
		{
		ani = obj.getVar().GetAnimationMap("OrbitalDisaster4", "character/gunner/animation/orbitaldisastersin4_body.ani"); 
		obj.setCurrentAnimation(ani);
		createOrbitalDisaster_Body_Four_BackGround(obj);
		createOrbitalDisaster_Body_Four_Screen(obj);
		createOrbitalDisaster_Body_Four_Back(obj);
		createOrbitalDisaster_Body_Four_Bottom(obj);
		createOrbitalDisaster_Body_Four_Front(obj);
		}else if(substate == 5 && isMyControlObject)
		{
		ani = obj.getVar().GetAnimationMap("OrbitalDisaster5", "character/gunner/animation/orbitaldisastersin5_body.ani"); 
		obj.setCurrentAnimation(ani);
		createOrbitalDisaster_Body_Five_BackGround(obj);
		createOrbitalDisaster_Body_Five_Screen(obj);
		createOrbitalDisaster_Body_Five_Back(obj);
		createOrbitalDisaster_Body_Five_Bottom(obj);
		createOrbitalDisaster_Body_Five_Front(obj);
		}else if(substate == 6 && isMyControlObject)
		{
		ani = obj.getVar().GetAnimationMap("OrbitalDisaster6", "character/gunner/animation/orbitaldisastersin6_body.ani"); 
		obj.setCurrentAnimation(ani);
		sq_SetMyShake(obj,10,400);
		local ani = obj.sq_GetCurrentAni();
		local delay = ani.getDelaySum(false);
		local atkCount = obj.sq_GetIntData(SKILL_ORBITAL_DISASTER , 6) ;
		obj.setTimeEvent(0,delay / atkCount,atkCount - 1,false);
		createOrbitalDisaster_Body_Six_BackGround(obj);
		createOrbitalDisaster_Body_Six_Screen(obj);
		createOrbitalDisaster_Body_Six_Back(obj);
		}else if(substate == 7)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_ORBITAL_DISASTER_END);
createOrbitalDisaster_End(obj ,0 ,0 ,0);
		}
}

function onKeyFrameFlag_OrbitalDisaster(obj,flagIndex)
{
	local substate = obj.getSkillSubState();
	local isMyControlObject = obj.sq_IsMyControlObject();
if(isMyControlObject)
    {
	if(substate == 1)
	{
		if(flagIndex == 0)
		{
		obj.sq_PlaySound("R_GN_ORBITAL_DISASTER_01");
		}else if(flagIndex == 1)
		{
		sq_flashScreen(obj,100,200,100,255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CONTACT);

		}
		return true;
	}else if(substate == 4)
	{
		if(flagIndex == 1)
		{
		sq_SetMyShake(obj,5,250);
		}else if(flagIndex == 2)
		{
		sq_SetMyShake(obj,3,1200);
		local ani = obj.sq_GetCurrentAni();
		local delay = ani.getDelaySum(1,2);
		local atkCount = obj.sq_GetIntData(SKILL_ORBITAL_DISASTER , 2) ;
		obj.setTimeEvent(0,delay / atkCount,atkCount - 1,false);
		}
		return true;
	}else if(substate == 5)
	{
		if(flagIndex == 0)
		{
		obj.sq_PlaySound("R_GN_ORBITAL_DISASTER_02");
		}else if(flagIndex == 1)
		{
		local objectManager = obj.getObjectManager();
		
		if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT)
		{
			local xPos = objectManager.getFieldXPos(950, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Launcher_Neo(obj, xPos, yPos)
		}
		if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT)
		{
			local xPos = objectManager.getFieldXPos(-100, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Launcher_Neo(obj, xPos, yPos)
		}
			//createUIAniWithIDPath(obj,63,"etc/ultimateskillani/gunner_launcher_neo.ani");
		}else if(flagIndex == 3)
		{
		CreateBeamAttackBox(obj);
		sq_SetMyShake(obj,10,400);
		}
		return true;
	}
    }
}

function onTimeEvent_OrbitalDisaster(obj, timeEventIndex, timeEventCount)
{
	local substate = obj.getSkillSubState();
if(substate == 4)
	{
	if (timeEventIndex == 0)
		{
		CreateMissileAttackBox(obj);
		}
	}else if(substate == 6)
	{
	if (timeEventIndex == 0)
		{
		CreateExplosionAttackBox(obj);
		}
	}
}

function onEndCurrentAni_OrbitalDisaster(obj)
{

	local substate = obj.getSkillSubState();

		if(substate == 0)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 1)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 2)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(3);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 3)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(4);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 4)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(5);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 5)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(6);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 6)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(7);
			obj.sq_AddSetStatePacket(STATE_ORBITAL_DISASTER,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 7)
		{
			obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);

		}

			return true;
}

function createOrbitalDisaster_End(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisasterendback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);

	sq_AddObject(obj,pooledObj,2,false);
}

function createOrbitalDisaster_Start(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisasterstartfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);

	sq_AddObject(obj,pooledObj,2,false);
}


function createOrbitalDisaster_Body_One(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin1screencover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(350, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Two(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin2screencover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(420, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(350, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Three_BackGround(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin3undercover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 60;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Three_Front(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin3screencover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 60;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Three_Position(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin3bottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 60;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}

function createOrbitalDisaster_Body_Four_Back(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin4back_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 85;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(300, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}


function createOrbitalDisaster_Body_Four_Bottom(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin4bottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 85;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(300, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}


function createOrbitalDisaster_Body_Four_Front(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin4front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 85;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(300, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Four_BackGround(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin4undercover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(350, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Four_Screen(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin4screencover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(300, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}

function createOrbitalDisaster_Body_Five_Back(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin5back_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}


function createOrbitalDisaster_Body_Five_Bottom(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin5bottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}


function createOrbitalDisaster_Body_Five_Front(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin5front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Five_BackGround(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin5undercover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Five_Screen(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin5screencover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}

function createOrbitalDisaster_Body_Six_Back(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin6back_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_CONTACT);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}

function createOrbitalDisaster_Body_Six_BackGround(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin6undercover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}
function createOrbitalDisaster_Body_Six_Screen(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/orbitaldisaster/orbitaldisastersin6screencover_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 50;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);

	sq_AddObject(obj,pooledObj,2,false);

}

function CreateBeamAttackBox(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_ORBITAL_DISASTER , STATE_ORBITAL_DISASTER, 1, 0.426);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/orbitaldisaster/orbitaldisasterbeam.ani", "passiveobject/new_skill/new_gunner/attackinfo/orbitaldisasterbeam.atk",true,atk,100,0,0,0);		
}

function CreateMissileAttackBox(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_ORBITAL_DISASTER , STATE_ORBITAL_DISASTER, 0, 0.426);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/orbitaldisaster/orbitaldisastermissile.ani", "passiveobject/new_skill/new_gunner/attackinfo/orbitaldisastermissile.atk",true,atk,100,0,0,0);		
}


function CreateExplosionAttackBox(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_ORBITAL_DISASTER , STATE_ORBITAL_DISASTER, 2, 0.426);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/orbitaldisaster/orbitaldisasterexplosion.ani", "passiveobject/new_skill/new_gunner/attackinfo/orbitaldisasterexplosion.atk",true,atk,100,0,0,0);		
}
function create_Gunner_Launcher_Neo(obj, xPos, yPos)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/neo/gunner_launcher_neo.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local objectManager = obj.getObjectManager();
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT)
	{	
		pooledObj.setCurrentDirection(ENUM_DIRECTION_RIGHT);
	}
	else if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT)
	{
		pooledObj.setCurrentDirection(ENUM_DIRECTION_LEFT);
	}
	sq_AddObject(obj, pooledObj, 0, false);
}