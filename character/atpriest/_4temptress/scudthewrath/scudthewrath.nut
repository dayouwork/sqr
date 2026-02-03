
function appendage_onStart_ScudTheWrath(CQk17APYBbD)
{
	
}

function checkExecutableSkill_ScudTheWrath(CQaJIMwV)
{
	if (!CQaJIMwV) return false;
	local CQ5Klj4PHd = CQaJIMwV.sq_IsUseSkill(SKILL_SCUDTHEWRATH);
	
	if (CQ5Klj4PHd)
	{
		CQaJIMwV.sq_IntVectClear();
		CQaJIMwV.sq_IntVectPush(0);
		CQaJIMwV.sq_AddSetStatePacket(STATE_SCUDTHEWRATH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ScudTheWrath(CQwILQGcYWEd)
{
	if (!CQwILQGcYWEd) return false;
	return true;
}

function onSetState_ScudTheWrath(CQZWlOu7I, CQ8vKVcZ, CQWgqR6ete, CQV33mJTZLZu)
{
	if(!CQZWlOu7I) return;
	local CQYLpaU4j = CQZWlOu7I.sq_GetVectorData(CQWgqR6ete, 0);
	CQZWlOu7I.setSkillSubState(CQYLpaU4j);
	local CQSPgXfaSq1 = sq_GetSkillLevel(CQZWlOu7I, SKILL_SCUDTHEWRATH);

	CQZWlOu7I.sq_StopMove();
	switch(CQYLpaU4j)
	{
	case 0:
		CQZWlOu7I.setCurrentAnimation(CQZWlOu7I.getVar().GetAnimationMap("atscudthewrath_transform_body", "character/priest/atanimation/atscudthewrath_transform_body.ani"));

		if(IsOnDepravitySevenSins(CQZWlOu7I))
			sq_GetCurrentAnimation(CQZWlOu7I).setCurrentFrameWithChildLayer(3);
		else
			sq_GetCurrentAnimation(CQZWlOu7I).setCurrentFrameWithChildLayer(0);
		break;
	case 1:
		CQZWlOu7I.sq_PlaySound(IsOnDepravitySevenSins(CQZWlOu7I) ? "R_PW_SCUDWRATH_DM":"R_PW_SCUDWRATH");
		CQZWlOu7I.setCurrentAnimation(CQZWlOu7I.getVar().GetAnimationMap("atscudthewrath_dash_01", "character/priest/atanimation/atscudthewrath_dash_01.ani"));

		CQZWlOu7I.sq_SetCurrentAttackInfo(ATK_SCUDTHEWRATHTRY);
		
		local CQfyFdCq = CQZWlOu7I.sq_GetIntData(SKILL_SCUDTHEWRATH, 0) + (CQZWlOu7I.sq_GetInputDirection(0) == CQZWlOu7I.getDirection() ? CQZWlOu7I.sq_GetIntData(SKILL_SCUDTHEWRATH, 1):0);
		local CQunbbshq3 = sq_GetDistancePos(CQZWlOu7I.getXPos(), CQZWlOu7I.getDirection(), CQfyFdCq);
		CQZWlOu7I.getVar("ScudTheWrathPos").clear_vector();
		CQZWlOu7I.getVar("ScudTheWrathPos").push_vector(CQZWlOu7I.getXPos());
		CQZWlOu7I.getVar("ScudTheWrathPos").push_vector(CQunbbshq3);
		CQZWlOu7I.getVar("ScudTheWrathPos").push_vector(sq_GetDistancePos(CQZWlOu7I.getXPos(), CQZWlOu7I.getDirection(), CQfyFdCq/2));
		CQZWlOu7I.getVar("ScudTheWrathPos").push_vector(CQfyFdCq/3*2);
		CQZWlOu7I.getVar("ScudTheWrathDamager").clear_obj_vector();
		
		if(CQZWlOu7I.isMyControlObject())
		{
			sq_flashScreen(CQZWlOu7I,0, 100, 190, 127, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_CreateDrawOnlyObject(CQZWlOu7I, "character/priest/effect/animation/atscudthewrath/atscudthewrath_screen.ani", 2, true);
		}
		break;
	case 2:
		CQZWlOu7I.setCurrentAnimation(CQZWlOu7I.getVar().GetAnimationMap("atscudthewrath_stop_01", "character/priest/atanimation/atscudthewrath_stop_01.ani"));

		CQZWlOu7I.sq_SetCurrentAttackInfo(ATK_ATSCUDTHEWRATH);
		CQZWlOu7I.sq_SetCurrentAttackBonusRate(CQZWlOu7I.sq_GetBonusRateWithPassive(SKILL_SCUDTHEWRATH, STATE_SCUDTHEWRATH, 0,1.0));
		
		break;
	case 3:
		CQZWlOu7I.setCurrentAnimation(CQZWlOu7I.getVar().GetAnimationMap("atscudthewrath_end_body", "character/priest/atanimation/atscudthewrath_end_body.ani"));

		break;
	}
	CQZWlOu7I.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function getScrollBasisPos_ScudTheWrath(CQMjFpmHNUI4)
{
	if (!CQMjFpmHNUI4) return false;
	local CQn5bLRox = CQMjFpmHNUI4.getSkillSubState();

	local CQGXB7DbJRG = sq_GetCurrentAnimation(CQMjFpmHNUI4);
	local CQhAtYWM = CQGXB7DbJRG.getDelaySum(false);
	if(CQMjFpmHNUI4.isMyControlObject())
	{
		local CQpu9ulDWS = CQMjFpmHNUI4.getVar("ScudTheWrathPos").get_vector(0);
		local CQ3UPH3v39ec = CQMjFpmHNUI4.getVar("ScudTheWrathPos").get_vector(2);
		local CQqkx5Fdb = CQMjFpmHNUI4.sq_GetStateTimer();
		
		if(CQn5bLRox == 1)
		{
			local CQK6ZztVPPo = sq_GetUniformVelocity(CQpu9ulDWS, CQ3UPH3v39ec, CQqkx5Fdb, CQhAtYWM);
			CQMjFpmHNUI4.sq_SetCameraScrollPosition(CQK6ZztVPPo, CQMjFpmHNUI4.getYPos(), 0); 
			
			return true;
		}
		else if(CQn5bLRox == 2)
		{
			CQMjFpmHNUI4.sq_SetCameraScrollPosition(CQ3UPH3v39ec, CQMjFpmHNUI4.getYPos(), 0); 
			return true;
		}
		else if(CQn5bLRox == 3)
		{
			local CQK6ZztVPPo = sq_GetUniformVelocity(CQ3UPH3v39ec, CQMjFpmHNUI4.getXPos(), CQqkx5Fdb, CQhAtYWM);
			CQMjFpmHNUI4.sq_SetCameraScrollPosition(CQK6ZztVPPo, CQMjFpmHNUI4.getYPos(), 0); 
			return true;
		}
	}

	return false;
}

function onEndCurrentAni_ScudTheWrath(CQsVZFLxiw)
{
	if(!CQsVZFLxiw) return;
	if(!CQsVZFLxiw.isMyControlObject()) return;
	local CQ6Dw2p78Lzp = CQsVZFLxiw.getSkillSubState();
	switch(CQ6Dw2p78Lzp)
	{
	case 3:
		CQsVZFLxiw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 2:
		CQsVZFLxiw.sq_IntVectClear();
		CQsVZFLxiw.sq_IntVectPush(3);
		if(CQsVZFLxiw.sq_GetIntData(SKILL_SCUDTHEWRATH, 3) != 0 && CQsVZFLxiw.getVar("nextPos").size_vector() == 2)	
		{
			CQsVZFLxiw.sq_IntVectPush(CQsVZFLxiw.getVar("nextPos").get_vector(0));
			CQsVZFLxiw.sq_IntVectPush(CQsVZFLxiw.getVar("nextPos").get_vector(1));
			CQsVZFLxiw.getVar("nextPos").clear_vector();
		}
		CQsVZFLxiw.sq_AddSetStatePacket(STATE_SCUDTHEWRATH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQsVZFLxiw.sq_IntVectClear();
		CQsVZFLxiw.sq_IntVectPush(CQ6Dw2p78Lzp + 1);
		CQsVZFLxiw.sq_AddSetStatePacket(STATE_SCUDTHEWRATH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ScudTheWrath(CQeo4TbOQ)
{
	if(!CQeo4TbOQ) return;
	local CQPQErdwGqU = CQeo4TbOQ.getSkillSubState();
	switch(CQPQErdwGqU)
	{
	case 1:
		local CQ8zjAXTcJ = CQeo4TbOQ.getVar("ScudTheWrathPos").get_vector(0);
		local CQW9HMwLsht = CQeo4TbOQ.getVar("ScudTheWrathPos").get_vector(1);
		local CQVNUhjE = CQeo4TbOQ.getVar("ScudTheWrathPos").get_vector(4);
		local CQYGGQMmWF = CQeo4TbOQ.getVar("ScudTheWrathPos").get_vector(5);
		
		local CQSEnOA3LRjG = sq_GetCurrentAnimation(CQeo4TbOQ);
		local CQfwMVeGh = CQSEnOA3LRjG.getDelaySum(false);
		local CQuxuRkiASY = CQeo4TbOQ.sq_GetStateTimer();
		local CQMdfmHg = sq_GetUniformVelocity(CQ8zjAXTcJ, CQW9HMwLsht, CQuxuRkiASY, CQfwMVeGh);
		local CQnMAauNoW = sq_GetUniformVelocity(CQVNUhjE, CQYGGQMmWF, CQuxuRkiASY, CQfwMVeGh);
		if(CQeo4TbOQ.isMovablePos(CQMdfmHg, CQnMAauNoW))
		{
			sq_setCurrentAxisPos(CQeo4TbOQ, 0, CQMdfmHg);
			sq_setCurrentAxisPos(CQeo4TbOQ, 1, CQnMAauNoW);
		}
		break;
	}
}
