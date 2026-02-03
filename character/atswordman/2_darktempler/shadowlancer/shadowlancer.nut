
function checkExecutableSkill_ShadowLancer(CQyGSpm1RDb)
{
	if (!CQyGSpm1RDb) return false;
	local CQNEYLRoONVFM = CQyGSpm1RDb.sq_IsUseSkill(SKILL_SHADOWLANCER);
	
	if (CQNEYLRoONVFM)
	{
		CQyGSpm1RDb.sq_IntVectClear();
		CQyGSpm1RDb.sq_IntVectPush(0);
		CQyGSpm1RDb.sq_AddSetStatePacket(STATE_SHADOWLANCER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShadowLancer(CQbeC7Sb4Y)
{
	if (!CQbeC7Sb4Y) return false;
	return true;
}

function onSetState_ShadowLancer(CQicrYrfbP5r, CQ1f7iTDXV, CQU1IH2tkxRj, CQHJ75FciIS6VS)
{
	if(!CQicrYrfbP5r) return;
	local CQjssztV85x = CQicrYrfbP5r.sq_GetVectorData(CQU1IH2tkxRj, 0);
	CQicrYrfbP5r.setSkillSubState(CQjssztV85x);
	local CQErTt8PQlLGB = sq_GetSkillLevel(CQicrYrfbP5r, SKILL_SHADOWLANCER);

	CQicrYrfbP5r.sq_StopMove();
	switch(CQjssztV85x)
	{
	case 0:
		CQicrYrfbP5r.sq_PlaySound("SW_SHADOW_LANCER");
		CQicrYrfbP5r.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWLANCERREADY);
		CQicrYrfbP5r.getVar("extraSpeed").setFloat(0, 0.0);
		break;
	case 1:
		CQicrYrfbP5r.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWLANCER);
		local CQ4WKFLeMa = sq_GetDistancePos(CQicrYrfbP5r.getXPos(), CQicrYrfbP5r.getDirection(),  sq_GetIntData(CQicrYrfbP5r, SKILL_SHADOWLANCER, 8));
		CQicrYrfbP5r.getVar("pos").clear_vector();
		CQicrYrfbP5r.getVar("pos").push_vector(CQicrYrfbP5r.getXPos());
		CQicrYrfbP5r.getVar("pos").push_vector(CQ4WKFLeMa);
		sq_moveWithParent(CQicrYrfbP5r, sq_CreateDrawOnlyObject(CQicrYrfbP5r, "character/swordman/effect/animation/atshadowlancer/13_dust.ani", ENUM_DRAWLAYER_NORMAL, true));
		
		if(CQicrYrfbP5r.isMyControlObject())
		{
			local CQQvq2p7c31r = CQicrYrfbP5r.getVar("aniSpeedRate").getFloat(0);
			CQicrYrfbP5r.sq_StartWrite();
			CQicrYrfbP5r.sq_WriteDword(SKILL_SHADOWLANCER);
			CQicrYrfbP5r.sq_WriteDword(CQicrYrfbP5r.sq_GetBonusRateWithPassive(SKILL_SHADOWLANCER, STATE_SHADOWLANCER, 0,1.0));	
			CQicrYrfbP5r.sq_WriteDword(CQicrYrfbP5r.sq_GetIntData(SKILL_SHADOWLANCER, 4));							
			CQicrYrfbP5r.sq_WriteFloat(CQicrYrfbP5r.getVar("aniSpeedRate").getFloat(0));
			CQicrYrfbP5r.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 60);
		}
		break;
	}
	changQingSetAnimationATSwordman(CQicrYrfbP5r, "extraSpeed");
}

function onEndCurrentAni_ShadowLancer(CQLg2TbZsUybZA)
{
	if(!CQLg2TbZsUybZA) return;
	if(!CQLg2TbZsUybZA.isMyControlObject()) return;
	local CQl3or9agp8 = CQLg2TbZsUybZA.getSkillSubState();
	switch(CQl3or9agp8)
	{
	case 1:
		CQLg2TbZsUybZA.sq_IntVectClear();
		CQLg2TbZsUybZA.sq_IntVectPush(1);
		CQLg2TbZsUybZA.sq_IntVectPush(1);
		CQLg2TbZsUybZA.sq_IntVectPush(150);
		CQLg2TbZsUybZA.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQLg2TbZsUybZA.sq_IntVectClear();
		CQLg2TbZsUybZA.sq_IntVectPush(CQl3or9agp8 + 1);
		CQLg2TbZsUybZA.sq_AddSetStatePacket(STATE_SHADOWLANCER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ShadowLancer(CQILgAZTt1sTA)
{
	if(!CQILgAZTt1sTA) return;
	local CQ7OoMQ4Lb = CQILgAZTt1sTA.getSkillSubState();
	switch(CQ7OoMQ4Lb)
	{
	case 1:
		local CQrtgjjEnDGM = CQILgAZTt1sTA.getVar("pos").get_vector(0);
		local CQCnDQMmANvJsW = CQILgAZTt1sTA.getVar("pos").get_vector(1);
		local CQcjvOAhTYC = sq_GetCurrentAnimation(CQILgAZTt1sTA);
		local CQA5BVeGoPwyI = CQcjvOAhTYC.getDelaySum(0, 4);
		local CQdXtRkiB8 = CQILgAZTt1sTA.sq_GetStateTimer();
		local CQyA9mHbwxoT = sq_GetUniformVelocity(CQrtgjjEnDGM, CQCnDQMmANvJsW, CQdXtRkiB8, CQA5BVeGoPwyI);
		if(CQILgAZTt1sTA.isMovablePos(CQyA9mHbwxoT, CQILgAZTt1sTA.getYPos()))
			sq_setCurrentAxisPos(CQILgAZTt1sTA, 0, CQyA9mHbwxoT);
		break;
	}
}



function ChangQingATSwordmanFun1ShadowLancer(CQNuOauMHIf9pe, CQbU8XcSf5P)
{
	local CQokOd6tIQ = CQNuOauMHIf9pe.getTopCharacter();
	if(CQokOd6tIQ) sq_moveWithParent(CQokOd6tIQ, CQNuOauMHIf9pe);
	local CQ26zbJd3aKO = sq_GetCustomAttackInfo(CQNuOauMHIf9pe, 87);
	sq_SetCurrentAttackBonusRate(CQ26zbJd3aKO, CQbU8XcSf5P.readDword());
	sq_SetCurrentAttackInfo(CQNuOauMHIf9pe, CQ26zbJd3aKO);

	CQNuOauMHIf9pe.getVar().push_vector(CQbU8XcSf5P.readDword());	
	
	setCurrentAnimationFromCutomIndex(CQNuOauMHIf9pe, 171);
	CQNuOauMHIf9pe.getCurrentAnimation().setSpeedRate(CQbU8XcSf5P.readFloat());
}


function ChangQingATSwordmanFun4ShadowLancer(CQmCZpoCb3UywD, CQJSQKROZUN, CQkD47VxjpWle)
{
	switch(CQJSQKROZUN)
	{
	case 0:
		CQmCZpoCb3UywD.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3ShadowLancer(CQaoEYI6S1)
{
	if(CQaoEYI6S1.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQaoEYI6S1);
}


function ChangQingATSwordmanFun7ShadowLancer(CQ5q4uqI7baf)
{
	if(!CQ5q4uqI7baf || !CQ5q4uqI7baf.isMyControlObject()) return;
	local CQwzpHgwqSh3kA = CQ5q4uqI7baf.getTopCharacter();
	if(!CQwzpHgwqSh3kA){
		sq_SendDestroyPacketPassiveObject(CQ5q4uqI7baf);
		return;
	}
	if(CQwzpHgwqSh3kA.getState() != STATE_SHADOWLANCER)
		sq_SendDestroyPacketPassiveObject(CQ5q4uqI7baf);
	return;
}


function ChangQingATSwordmanFun5ShadowLancer(CQZ9h5BTNND, CQzNGzWKxYcAT)
{
	local CQOGntlEaP = CQZ9h5BTNND.getState();
	switch(CQzNGzWKxYcAT)
	{
	case 1:
		local CQ8EMF3mR7QQ = CQZ9h5BTNND.getCurrentAnimation().getDelaySum(1, 6);
		CQZ9h5BTNND.setTimeEvent(0, CQ8EMF3mR7QQ/CQZ9h5BTNND.getVar().get_vector(0), CQZ9h5BTNND.getVar().get_vector(0) + 1, true);
		break;
	}
	return true;
}
