function checkExecutableSkill_Vanishingillusion(obj)
{
	if(!obj) return false;
	local b_useskill = obj.sq_IsUseSkill(SKILL_Vanishingillusion);
	if(b_useskill) {
		obj.getVar("num").clear_vector();
		obj.getVar("num").push_vector(0);
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_Vanishingillusion, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Vanishingillusion(obj)
{
	if(!obj) return false;
	return true;
}

function onSetState_Vanishingillusion(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	
	if(substate == 0)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_Vanishingillusion_Start_Body);
		obj.sq_PlaySound("VANISHING_ILLUSION_CAST");
		sq_flashScreen(obj,300,300,300,153, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
	}
	else if(substate == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_Vanishingillusion_Start_Body_Jump);
		obj.sq_PlaySound("VANISHING_ILLUSION_DASH");
	}
	else if(substate == 2)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_Vanishingillusion_Move_Body);
		obj.sq_PlaySound("VANISHING_ILLUSION_ADD");
		sq_SetMyShake(obj, 5, 300);
		CreateVanishingillusion_Move(obj, 0, 0, 0);
		CreateVanishingillusion_HitBackEffect(obj, 0, 0, 0);
		CreateVanishingillusion_HitFront(obj, 0, 0, 0);
		
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_Vanishingillusion, STATE_Vanishingillusion, 1, 1.0);
		obj.sq_StartWrite();
		obj.sq_WriteDword(50);
		obj.sq_WriteDword(0);
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_SendCreatePassiveObjectPacket(24399, 0, 0, 0, 0);

		local ani = obj.sq_GetCurrentAni();
		local delay = ani.getDelaySum(false);

		obj.getVar("len").clear_vector();
		obj.getVar("len").push_vector(delay);
		obj.getVar("len").push_vector(obj.getXPos());
	}
	else if(substate == 3)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_Vanishingillusion_MoveEnd_Body);
		CreateVanishingillusion_MoveEnd1(obj, 0, 0, 0);
		CreateVanishingillusion_MoveEnd2(obj, 0, 0, 0);
	}
}

function onProc_Vanishingillusion(obj)
{

	if(!obj) return;

	local substate = obj.getSkillSubState();

	local pAni = obj.sq_GetCurrentAni();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	
	if(substate == 0)
	{
		
	}
	else if(substate == 1) 
	{
		
	}
	else if(substate == 2) 
	{
		local posX =obj.getVar("len").get_vector(1);
		local delayT = obj.getVar("len").get_vector(0);
		
		local v = sq_GetAccel(0, 430, currentT, delayT, true);
		local srcX = posX;
		local dstX = sq_GetDistancePos(srcX, obj.getDirection(), v);
		if(obj.isMovablePos(dstX,obj.getYPos() ) )
		{
			sq_setCurrentAxisPos(obj,0, dstX);
		}
	}
}

function onAttack_Vanishingillusion(obj, damager, boundingBox, isStuck)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();

	if(substate == 2)
	{
		createMultingCrossSlashHitEffect1(obj,damager);
		createMultingCrossSlashHitEffect2(obj,damager);
	}
}

function onEndCurrentAni_Vanishingillusion(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	if(substate == 0) {
		obj.setObjectHeight(obj.getObjectHeight()-1000);
		local vx = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 500);
		if( obj.isMovablePos(vx, obj.getYPos()))
		{
			sq_setCurrentAxisPos(obj, 0, vx);
			obj.setCurrentDirection(sq_GetOppositeDirection(obj.getDirection()));
		}
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(STATE_Vanishingillusion, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else if(substate == 1) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(2);
		obj.sq_AddSetStatePacket(STATE_Vanishingillusion, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else if(substate == 2) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(3);
		obj.sq_AddSetStatePacket(STATE_Vanishingillusion, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else if(substate == 3) {
		obj.setCurrentDirection(sq_GetOppositeDirection(obj.getDirection()));
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function getScrollBasisPos_Vanishingillusion(obj)
{
	
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.sq_GetCurrentAni();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	
	if (obj.isMyControlObject())
	{
		local xPos = obj.getXPos();
		local distance = 200;
		local destX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), distance);
		local speedrate = 300;
		if(substate == 0)
		{
			if(frmIndex > 5)
			{
				local stateTimer = obj.sq_GetStateTimer();
				xPos = sq_GetUniformVelocity(xPos, destX, stateTimer, speedrate);
			}
		}
		obj.sq_SetCameraScrollPosition(xPos, obj.getYPos(), 0);
		
		return true;
	}
	
	return false;
}

function onKeyFrameFlag_Vanishingillusion(obj,flagIndex)
{
	local state = obj.getSkillSubState();

	if(state == 2)
	{
		local atk = obj.sq_GetBonusRateWithPassive(SKILL_Vanishingillusion , STATE_Vanishingillusion , 0, 1.0);
		sq_createAttackObjectWithPath(obj, 
		"passiveobject/character/mage/animation/cosmiccalamity/Vanishingillusion.ani", 
		"passiveobject/character/mage1/attackinfo/vanishingillusionhit.atk",
		true,atk,100,0,0,0);
		sq_SetMyShake(obj,15,150);
	}
	return true;
}

//HitBackEffect
function CreateVanishingillusion_HitBackEffect(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","character/thief/effect/animation/vanishingillusion/hitend/hitend_back_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

//HitBackEffect
function CreateVanishingillusion_HitFront(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","character/thief/effect/animation/vanishingillusion/hitend/hitend_front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

//Move
function CreateVanishingillusion_Move(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","character/thief/effect/animation/vanishingillusion/move/moveshine_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

//MoveEnd1
function CreateVanishingillusion_MoveEnd1(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","character/thief/effect/animation/vanishingillusion/moveend/moveend_back_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}
//MoveEnd2
function CreateVanishingillusion_MoveEnd2(obj, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","character/thief/effect/animation/vanishingillusion/moveend/moveend_front_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

//hit
function CreateVanishingillusion_Hit(obj, damager, size, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","character/thief/effect/animation/vanishingillusion/hitend/hitendslash_00.ani");
	local sizeRate = size.tofloat() / 100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(damager.getXPos() + disX ,damager.getYPos() + disY,damager.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}