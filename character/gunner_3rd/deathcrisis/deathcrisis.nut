



function checkExecutableSkill_DeathCrisis(obj)  
{
	if (!obj) return false;
		local isUseSkill = obj.sq_IsUseSkill(SKILL_DEATHCRISIS);
		if (isUseSkill)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_DEATHCRISIS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}

function checkCommandEnable_DeathCrisis(obj)
{

		return true;

}

function onSetState_DeathCrisis(obj, state, datas, isResetTimer)
{


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	local skilllevel = sq_GetSkillLevel(obj, SKILL_DEATHCRISIS);
	local isMyControlObject = obj.sq_IsMyControlObject();

		if(substate == 0)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DEATHCRISIS_START);
		obj.setTimeEvent(0, 70, 60, false);

		}else if(substate == 1 && isMyControlObject)
		{
		obj.sq_ZStop();
		local zPos = 800;
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DEATHCRISIS_SHOOT);
		obj.sq_SetCurrentPos(obj, obj.getXPos(), obj.getYPos(), zPos);
		}else if(substate == 2)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DEATHCRISIS_END);
		}
}

function onKeyFrameFlag_DeathCrisis(obj,flagIndex)
{
	if(!obj)
		return false;
	local isMyControlObject = obj.sq_IsMyControlObject();
	local substate = obj.getSkillSubState();
	if(substate == 0 && isMyControlObject)
		{
		if(flagIndex == 0)
		{
		sq_flashScreen(obj,300,5000,200,250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CONTACT);
		
		}
		}else if(substate == 1)
		{
		if (isMyControlObject )
			{
				if(flagIndex == 0)
				{
				
		if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT )
		{
				createDeathCrisis_Body_Right(obj);
				createDeathCrisis_Effect_Right(obj);
				createDeathCrisis_Effect2_Right(obj);
		}else{
				createDeathCrisis_Body_Left(obj);
				createDeathCrisis_Effect_Left(obj);
				createDeathCrisis_Effect2_Left(obj);
			}
				
				}else if(flagIndex == 7)
				{
				obj.sq_SetShake(obj, 4, 180);
				
				}else if(flagIndex == 12)
				{
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 13)
				{
				obj.sq_SetShake(obj, 4, 180);
				
				}else if(flagIndex == 19)
				{
				CreatShootHit(obj);
				
				}else if(flagIndex == 27)
				{
				CreatShootHit(obj);
				
				}else if(flagIndex == 30)
				{
				CreatShootHit(obj);
				
				}else if(flagIndex == 34)
				{
				obj.sq_SetShake(obj, 4, 120);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 39)
				{
				CreatShootHit(obj);
				obj.sq_SetShake(obj, 4, 180);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 44)
				{
				CreatShootHit(obj);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 53)
				{
				obj.sq_SetShake(obj, 4, 180);
				sq_flashScreen(obj,0,0,120,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 59)
				{
				CreatShootMultiHit(obj);
				obj.sq_SetShake(obj, 4, 240);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 61)
				{
				CreatShootMultiHit(obj);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 63)
				{
				CreatShootMultiHit(obj);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 69)
				{
		local objectManager = obj.getObjectManager();
		
		if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT)
		{
			local xPos = objectManager.getFieldXPos(1000, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Ranger_Neo(obj, xPos, yPos)
		}
		if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT)
		{
			local xPos = objectManager.getFieldXPos(0, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Ranger_Neo(obj, xPos, yPos)
		}

				
				}else if(flagIndex == 72)
				{
				
				}else if(flagIndex == 78)
				{
				CreatFrontShoot(obj);
				obj.sq_SetShake(obj, 4, 240);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 81)
				{
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				
				}else if(flagIndex == 89)
				{
				CreatGunhawkExplosion(obj);
				obj.sq_SetShake(obj, 5, 180);
				sq_flashScreen(obj,0,0,60,204, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				
				}else if(flagIndex == 91)
				{
				obj.setTimeEvent(1, 40, 10, true);
				
				}else if(flagIndex == 96)
				{
				obj.sq_SetShake(obj, 8, 900);
				
				}
			}
		}
		return true;
}

function onTimeEvent_DeathCrisis(obj, timeEventIndex, timeEventCount)
{

	if (timeEventIndex == 0)
	{
		CreatGunhawkMultiHit(obj);
	}
	if (timeEventIndex == 1)
	{
		CreatFinishMultiHItShoot(obj);
	}


}

function onEndCurrentAni_DeathCrisis(obj)
{

	local substate = obj.getSkillSubState();

		if(substate == 0)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_DEATHCRISIS,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 1)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_SetCurrentPos(obj ,obj.getXPos() ,obj.getYPos() ,0);
			obj.sq_AddSetStatePacket(STATE_DEATHCRISIS,STATE_PRIORITY_IGNORE_FORCE, true);

		}else if(substate == 2)
		{
			obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);

		}
}

function createDeathCrisis_Body_Right(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/animation/deathcrisisbody_body.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(50, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,obj.getYPos() ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createDeathCrisis_Effect_Right(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/deathcrisis/deathcrisiseffect01_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(50, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,obj.getYPos() ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}
function createDeathCrisis_Effect2_Right(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/deathcrisis/deathcrisiseffect02_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(50, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,obj.getYPos() ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createDeathCrisis_Body_Left(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/animation/deathcrisisbody_body.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(700, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,obj.getYPos() ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function createDeathCrisis_Effect_Left(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/deathcrisis/deathcrisiseffect01_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(750, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,obj.getYPos() ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}
function createDeathCrisis_Effect2_Left(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/deathcrisis/deathcrisiseffect02_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(750, ENUM_DRAWLAYER_COVER);
	local yPos = objectManager.getFieldYPos(450, 0, ENUM_DRAWLAYER_COVER);
	pooledObj.setCurrentPos(xPos ,obj.getYPos() ,0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);

}

function CreatGunhawkMultiHit(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DEATHCRISIS , STATE_DEATHCRISIS, 0, 1.0);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/deathcrisis/deathcrisisgunhawkattack.ani", "passiveobject/new_skill/new_gunner/attackinfo/deathcrisisgunhawkattack.atk",true,atk,100,0,0,-788);		
}
function CreatShootHit(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DEATHCRISIS , STATE_DEATHCRISIS, 1, 1.0);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/deathcrisis/deathcrisisshootattack.ani", "passiveobject/new_skill/new_gunner/attackinfo/deathcrisisshootattack.atk",true,atk,100,0,0,0);		
}
function CreatShootMultiHit(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DEATHCRISIS , STATE_DEATHCRISIS, 2, 1.0);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/deathcrisis/deathcrisismultishootattack.ani", "passiveobject/new_skill/new_gunner/attackinfo/deathcrisismultishootattack.atk",true,atk,100,0,0,0);		
}
function CreatFrontShoot(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DEATHCRISIS , STATE_DEATHCRISIS, 3, 1.0);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/deathcrisis/deathcrisisfrontshootattack.ani", "passiveobject/new_skill/new_gunner/attackinfo/deathcrisisfrontshootattack.atk",true,atk,100,-4,0,3);		
}
function CreatGunhawkExplosion(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DEATHCRISIS , STATE_DEATHCRISIS, 4, 1.0);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/deathcrisis/deathcrisisfinishgunhawkattack.ani", "passiveobject/new_skill/new_gunner/attackinfo/deathcrisisfinishgunhawkattack.atk",true,atk,100,0,0,0);		
}
function CreatFinishMultiHItShoot(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_DEATHCRISIS , STATE_DEATHCRISIS, 5, 1.0);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/deathcrisis/deathcrisisfinishmultihitshoot.ani", "passiveobject/new_skill/new_gunner/attackinfo/deathcrisisfinishmultihitshoot.atk",true,atk,100,0,0,0);		
}

function create_Gunner_Ranger_Neo(obj, xPos, yPos)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/neo/gunner_ranger_neo.ani");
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