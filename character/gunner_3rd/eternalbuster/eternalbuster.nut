function checkExecutableSkill_EternalBuster(obj)  
{
	if (!obj) return false;
		local isUseSkill = obj.sq_IsUseSkill(SKILL_ETERNAL_BUSTER);
		if (isUseSkill)
		{
		obj.sq_AddSetStatePacket(STATE_ETERNAL_BUSTER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}

function checkCommandEnable_EternalBuster(obj)
{

		return true;

}

function onSetState_EternalBuster(obj, state, datas, isResetTimer)
{


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	local skilllevel = sq_GetSkillLevel(obj, SKILL_ETERNAL_BUSTER);
	local isMyControlObject = obj.sq_IsMyControlObject();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_ETERNAL_BUSTER_START);

		createEternalBusters_06(obj ,0 ,0 ,0);
		createEternalBusters_Floor(obj ,0 ,-1 ,0);
		createEternalBusters_SoldierFTransition(obj ,0 ,-13 ,0);
		createEternalBusters_SoldierFTransition_02(obj ,0 ,-8 ,0);
		createEternalBusters_SoldierFTransition_03(obj ,0 ,0 ,0);
		createEternalBusters_SoldierMTransition(obj ,10 ,-5 ,0);
		createEternalBusters_SoldierMTransition_02(obj ,-20 ,-8 ,0);
		createEternalBusters_SoldierMTransition_03(obj ,-10 ,-6 ,0);


}

function onKeyFrameFlag_EternalBuster(obj,flagIndex)
{
	local substate = obj.getSkillSubState();
	local skilllevel = sq_GetSkillLevel(obj, SKILL_ETERNAL_BUSTER);

	if( flagIndex == 0)
	{
		local attackBonusRate = 0;
		attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_ETERNAL_BUSTER, STATE_ETERNAL_BUSTER, 2, 0.55147);
		local attackBonusRate2 = 0;
		attackBonusRate2 = obj.sq_GetBonusRateWithPassive(SKILL_ETERNAL_BUSTER, STATE_ETERNAL_BUSTER, 0, 0.55147);
		local attackBonusRate3 = 0;
		attackBonusRate3 = obj.sq_GetBonusRateWithPassive(SKILL_ETERNAL_BUSTER, STATE_ETERNAL_BUSTER, 1, 0.55147);
		local atkCount = obj.sq_GetIntData(SKILL_ETERNAL_BUSTER , 4) ;
		local atkCount2 = obj.sq_GetIntData(SKILL_ETERNAL_BUSTER , 0) ;
		obj.sq_StartWrite();
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_WriteDword(8);
		obj.sq_WriteDword(attackBonusRate2);
		obj.sq_WriteDword(attackBonusRate3);
		obj.sq_WriteDword(atkCount);
		obj.sq_WriteDword(atkCount2);
		obj.sq_SendCreatePassiveObjectPacket(24328, 0, 0, 0, 0);

	return true;
	}

}


function onEndCurrentAni_EternalBuster(obj)
{

	local substate = obj.getSkillSubState();

	obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);
}



function createEternalBusters_06(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_06.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());

	sq_AddObject(obj,pooledObj,2,false);
}

function createEternalBusters_Floor(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbustersfloor_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());

	sq_AddObject(obj,pooledObj,2,false);
}
function createEternalBusters_SoldierFTransition(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_soldierftransition.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	pooledObj.setDrawLayer(ENUM_DRAWLAYER_COVER);
	sq_AddObject(obj,pooledObj,2,false);
}
function createEternalBusters_SoldierFTransition_02(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_soldierftransition_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	pooledObj.setDrawLayer(ENUM_DRAWLAYER_BOTTOM);
	sq_AddObject(obj,pooledObj,2,false);
}
function createEternalBusters_SoldierFTransition_03(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_soldierftransition_03.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());

	sq_AddObject(obj,pooledObj,2,false);
}

function createEternalBusters_SoldierMTransition(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_soldiermtransition.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	pooledObj.setDrawLayer(ENUM_DRAWLAYER_COVER);
	sq_AddObject(obj,pooledObj,2,false);
}
function createEternalBusters_SoldierMTransition_02(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_soldiermtransition_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());

	sq_AddObject(obj,pooledObj,2,false);
}
function createEternalBusters_SoldierMTransition_03(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/eternalbuster/eternalbusters_soldiermtransition_03.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	pooledObj.setDrawLayer(ENUM_DRAWLAYER_COVER);
	sq_AddObject(obj,pooledObj,2,false);
}

function CreatAttack3DummyObject(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_ETERNAL_BUSTER , STATE_ETERNAL_BUSTER, 2, 0.55147);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/eternalbuster/eternalbusterdummy3.ani", "passiveobject/new_skill/new_gunner/attackinfo/eternalbusterdummy3.atk",true,atk,100,0,0,0);		
}
function CreatAttack2DummyObject(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_ETERNAL_BUSTER , STATE_ETERNAL_BUSTER, 0, 0.55147);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/eternalbuster/eternalbusterdummy2.ani", "passiveobject/new_skill/new_gunner/attackinfo/eternalbusterdummy3.atk",true,atk,100,0,0,0);		
}
function CreatAttack1DummyObject(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_ETERNAL_BUSTER , STATE_ETERNAL_BUSTER, 1, 0.55147);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/eternalbuster/eternalbusterdummy1.ani", "passiveobject/new_skill/new_gunner/attackinfo/eternalbusterdummy3.atk",true,atk,100,0,0,0);		
}



