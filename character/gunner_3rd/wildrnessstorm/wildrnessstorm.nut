function checkExecutableSkill_WildrnessStorm(obj)
{

		local isUseSkill = obj.sq_IsUseSkill(SKILL_WILDRNESS_STORM);
		if (isUseSkill)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_WILDRNESS_STORM, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}


function checkCommandEnable_WildrnessStorm(obj)
{

		return true;

}


function onSetState_WildrnessStorm(obj, state, datas, isResetTimer)
{


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	obj.sq_ZStop();
	local ani = null;
	local skilllevel = sq_GetSkillLevel(obj, SKILL_WILDRNESS_STORM);

		if(substate == 0)
		{
		ani = obj.getVar().GetAnimationMap("WildrnessStormBody", "character/gunner/animation/wildrnessstormbody1_awakebody_spirfire_0001.ani"); 
		obj.setCurrentAnimation(ani);
		obj.getVar("Pos").clear_vector();
		obj.getVar("Pos").push_vector( obj.getXPos() );
		obj.getVar("Pos").push_vector( obj.getYPos() );	
		if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT )
		{
		xPos = objectManager.getFieldXPos(600, ENUM_DRAWLAYER_COVER);
		}
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
		}else if(substate == 1)
		{
		ani = obj.getVar().GetAnimationMap("WildrnessStormStart", "character/gunner/animation/wildrnessstormstart_awakebody_spirfire_0001.ani"); 
		obj.setCurrentAnimation(ani);

	local sq_var = obj.getVar();
	local objectsSize = sq_var.get_obj_vector_size();
	for(local i=0;i<objectsSize;++i)
	{
		local damager = sq_var.get_obj_vector(i);
		if(damager)
		sq_ChangeDrawLayer(damager, ENUM_DRAWLAYER_COVER);
	}
		}

}

function onKeyFrameFlag_WildrnessStorm(obj,flagIndex)
{
	local substate = obj.getSkillSubState();
	local isMyControlObject = obj.sq_IsMyControlObject();
	local X = obj.getVar("Pos").get_vector(0);
	local Y = obj.getVar("Pos").get_vector(1);
	if(isMyControlObject)
	{

	if(substate == 0)
	{
		if(flagIndex == 0)
		{
		sq_EffectLayerAppendage(obj,sq_RGB(255,255,255),255,39,0,218);
		return true;
		}else if (flagIndex == 1)
				{
		//playGroupSound0
				}else if (flagIndex == 5)
				{
createWildrnessStorm_Binocular(obj);
		return true;
				}else if (flagIndex == 10)
				{
createWildrnessStorm_Telescope(obj);
		return true;
				}else if (flagIndex == 15)
				{
createWildrnessStorm_readyShot(obj);
		return true;
				}
	}else if(substate == 1)
	{
		if(flagIndex == 0)
		{
		local objectManager = obj.getObjectManager();
		
		if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT)
		{
			local xPos = objectManager.getFieldXPos(950, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Spitfire_Neo(obj, xPos, yPos)
		}
		if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT)
		{
			local xPos = objectManager.getFieldXPos(-100, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Spitfire_Neo(obj, xPos, yPos)
		}
			//createUIAniWithIDPath(obj,65,"etc/ultimateskillani/gunner_spitfire_neo.ani");
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(250, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(370, 0, ENUM_DRAWLAYER_COVER);
		if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT )
		{
		xPos = objectManager.getFieldXPos(600, ENUM_DRAWLAYER_COVER);
		}
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
			sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_CONTACT);
			createWildrnessStormStart_00(obj);
			createWildrnessStormStart_AwakeBody_Spirfire_0001(obj);
		return true;
		}else if(flagIndex == 1)
		{
		return true;
		}else if(flagIndex == 20)
		{
		obj.sq_SetCurrentPos(obj, X, Y, 800);
		//return true;
		}else if(flagIndex == 21)
		{
		local atkCount = obj.sq_GetIntData(SKILL_WILDRNESS_STORM , 0) ;
		obj.setTimeEvent(0,1320 / atkCount ,0,true);
		return true;
		}else if(flagIndex == 23)
		{
		createWildrnessStormSuppresiveFire_44(obj);
		return true;
		}else if(flagIndex == 27)
		{
		sq_SetMyShake(obj,1,1200);
		return true;
		}else if(flagIndex == 35)
		{
		return true;
		}else if(flagIndex == 37)
		{

		return true;
		}else if(flagIndex == 38)
		{
		return true;
		}else if(flagIndex == 40)
		{
		obj.setTimeEvent(0,100 ,1,false);
		obj.setTimeEvent(1,650 ,0,true);
		createWildrnessStormSniper_77(obj);
		return true;
		}else if(flagIndex == 41)
		{
		return true;
		}else if(flagIndex == 53)
		{
		obj.setTimeEvent(1,100 ,1,false);
		CreateAttack_TargetShot(obj);
		return true;
		}else if(flagIndex == 65)
		{
		createCoverImage_72(obj);
	createWildrnessStormExplosion_72(obj);
	createWildrnessStormExplosion_52(obj);
	//createExplosionFloor_02(obj);
	CreateAttack_TargetShot(obj);
		return true;
		}else if(flagIndex == 75)
		{
		obj.setTimeEvent(2,150 ,0,true);
		return true;
		}else if(flagIndex == 91)
		{
		obj.setTimeEvent(2,100 ,1,false);
		return true;
		}
	}

	}
}


function onTimeEvent_WildrnessStorm(obj, timeEventIndex, timeEventCount)
{
    if (timeEventIndex == 0)
    {
		CreateAttack_Fire(obj);
    }else if (timeEventIndex == 1)
    {
		CreateAttack_Shot(obj);
    }else if (timeEventIndex == 2)
    {
	CreateAttack_Explosion(obj);
    }

}

function onAttack_WildrnessStorm(obj, damager, boundingBox, isStuck)
{
	local substate = obj.getSkillSubState();
		if(substate == 1)
		{

	}
	return true;
}

function onEndCurrentAni_WildrnessStorm(obj)
{

	local substate = obj.getSkillSubState();

		if(substate == 0)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_WILDRNESS_STORM,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 1)
		{
	local X = obj.getVar("Pos").get_vector(0);
	local Y = obj.getVar("Pos").get_vector(1);
	obj.sq_SetCurrentPos(obj, X, Y, 0);
	sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_NORMAL);

			obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);

		}

			return true;
}

function createExplosionFloor_02(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/explosionfloor_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStormExplosion_72(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/wildrnessstormexplosion_72.ani");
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
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStormExplosion_52(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/wildrnessstormexplosion_52.ani");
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
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createCoverImage_72(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/coverimage_72.ani");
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
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStormSniper_77(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/wildrnessstormsniper_77.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(450, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStormSuppresiveFire_44(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/wildrnessstormsuppresivefire_44.ani");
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
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStormStart_00(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/wildrnessstormstart_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	//pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStormStart_AwakeBody_Spirfire_0001(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/wildrnessstormstart_awakebody_spirfire_0001.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStorm_Binocular(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/target/wildrnessstrombinocular_05.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 180;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(450, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStorm_Telescope(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/target/targetloop_targetloop.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(450, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(300, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createWildrnessStorm_readyShot(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/wildrnessstorm/target/wildrnessstromtargetlock_04.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);

	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);

	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(350, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(300, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,yPos ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function CreateAttack_Fire(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_WILDRNESS_STORM , STATE_WILDRNESS_STORM, 0, 0.50441);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/wildrnessstorm/wildrnessstormfire.ani", "passiveobject/new_skill/new_gunner/attackinfo/wildrnessstormfire.atk",true,atk,100,0,0,-800);		
}
function CreateAttack_Shot(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_WILDRNESS_STORM , STATE_WILDRNESS_STORM, 1, 0.50441);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/wildrnessstorm/wildrnessstormshot.ani", "passiveobject/new_skill/new_gunner/attackinfo/wildrnessstormshot.atk",true,atk,100,0,0,-800);		
}
function CreateAttack_TargetShot(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_WILDRNESS_STORM , STATE_WILDRNESS_STORM, 3, 0.50441);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/wildrnessstorm/wildrnessstormtargetshot.ani", "passiveobject/new_skill/new_gunner/attackinfo/wildrnessstormtargetshot.atk",true,atk,100,0,0,-800);		
}
function CreateAttack_Explosion(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_WILDRNESS_STORM , STATE_WILDRNESS_STORM, 4, 0.50441);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/wildrnessstorm/wildrnessstormtargetshot.ani", "passiveobject/new_skill/new_gunner/attackinfo/wildrnessstormexplosion.atk",true,atk,100,0,0,-800);		
}

function create_Gunner_Spitfire_Neo(obj, xPos, yPos)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/neo/gunner_spitfire_neo.ani");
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