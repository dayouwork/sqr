
function checkExecutableSkill_LastGenesis(CQaQgEOp1A)
{
	if (!CQaQgEOp1A) return false;
	local CQ5zFLQjY8qs = CQaQgEOp1A.sq_IsUseSkill(SKILL_LASTGENESIS);
	
	if (CQ5zFLQjY8qs)
	{
		CQaQgEOp1A.sq_IntVectClear();
		CQaQgEOp1A.sq_IntVectPush(IsOnDepravitySevenSins(CQaQgEOp1A) ? 1:0);
		CQaQgEOp1A.sq_AddSetStatePacket(STATE_LASTGENESIS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LastGenesis(CQw9v8h1L)
{
	if (!CQw9v8h1L) return false;
	return true;
}

function onSetState_LastGenesis(CQZMBvNFhOu, CQlHvitny69m, CQIaBJzR6, CQ7et65Dmsk)
{
	if(!CQZMBvNFhOu) return;
	local CQrc8xHy = CQZMBvNFhOu.sq_GetVectorData(CQIaBJzR6, 0);
	CQZMBvNFhOu.setSkillSubState(CQrc8xHy);
	local CQAfOyuYzmbK = sq_GetSkillLevel(CQZMBvNFhOu, SKILL_LASTGENESIS);

	CQZMBvNFhOu.sq_StopMove();
	CQZMBvNFhOu.sq_ZStop();
	switch(CQrc8xHy)
	{
	case 0:
		CQZMBvNFhOu.setCurrentAnimation(CQZMBvNFhOu.getVar().GetAnimationMap("atlastgenesis_transformation1_body1", "character/priest/atanimation/atlastgenesis_transformation1_body1.ani"));

		break;
	case 1:
		CQZMBvNFhOu.sq_PlaySound(IsOnDepravitySevenSins(CQZMBvNFhOu) ? "PW_LASTGENESIS_DM_01":"PW_LASTGENESIS_01");
		CQZMBvNFhOu.setCurrentAnimation(CQZMBvNFhOu.getVar().GetAnimationMap("atlastgenesis_casting_body1", "character/priest/atanimation/atlastgenesis_casting_body1.ani"));

		CQZMBvNFhOu.getVar("LastGenesisDamager").clear_obj_vector();
		CQZMBvNFhOu.getVar("LastGenesisBoom").setBool(0, false);
		break;
	case 2:	
		CQZMBvNFhOu.sq_PlaySound(IsOnDepravitySevenSins(CQZMBvNFhOu) ? "PW_LASTGENESIS_DM_02":"PW_LASTGENESIS_02");
		CQZMBvNFhOu.setCurrentAnimation(CQZMBvNFhOu.getVar().GetAnimationMap("atlastgenesis_att1_body", "character/priest/atanimation/atlastgenesis_att1_body.ani"));

		CQZMBvNFhOu.sq_SetCurrentAttackInfo(ATK_LASTGENESISSMASH);
		local CQd1zFcVp = CQZMBvNFhOu.sq_GetBonusRateWithPassive(SKILL_LASTGENESIS, STATE_LASTGENESIS, 0,1.0);
		CQZMBvNFhOu.sq_SetCurrentAttackBonusRate(CQd1zFcVp);
		break;
	case 3:	
		CQZMBvNFhOu.sq_PlaySound(IsOnDepravitySevenSins(CQZMBvNFhOu) ? "PW_LASTGENESIS_DM_03":"PW_LASTGENESIS_03");
		CQZMBvNFhOu.setCurrentAnimation(CQZMBvNFhOu.getVar().GetAnimationMap("atlastgenesis_finish1_body", "character/priest/atanimation/atlastgenesis_finish1_body.ani"));

		CQZMBvNFhOu.sq_SetCurrentAttackInfo(ATK_LASTGENESISFINSH);
		local CQd1zFcVp = CQZMBvNFhOu.sq_GetBonusRateWithPassive(SKILL_LASTGENESIS, STATE_LASTGENESIS, 2,1.0);
		CQZMBvNFhOu.sq_SetCurrentAttackBonusRate(CQd1zFcVp);
		break;
	case 4:	
		CQZMBvNFhOu.sq_PlaySound(IsOnDepravitySevenSins(CQZMBvNFhOu) ? "PW_LASTGENESIS_DM_03":"PW_LASTGENESIS_03");
		CQZMBvNFhOu.setCurrentAnimation(CQZMBvNFhOu.getVar().GetAnimationMap("atlastgenesis_finish2_body", "character/priest/atanimation/atlastgenesis_finish2_body.ani"));

		CQZMBvNFhOu.sq_SetCurrentAttackInfo(ATK_LASTGENESISFINSH);
		local CQd1zFcVp = CQZMBvNFhOu.sq_GetBonusRateWithPassive(SKILL_LASTGENESIS, STATE_LASTGENESIS, 2,1.0);
		CQZMBvNFhOu.sq_SetCurrentAttackBonusRate(CQd1zFcVp);
		CQZMBvNFhOu.sq_SetStaticSpeedInfo(0, 0, 0, 1200, 0.0, 0.0);
		break;
	case 5:
		CQZMBvNFhOu.setCurrentAnimation(CQZMBvNFhOu.getVar().GetAnimationMap("atlastgenesis_transformation2_body1", "character/priest/atanimation/atlastgenesis_transformation2_body1.ani"));

		break;
	}
}

function onBeforeAttack_LastGenesis(CQbILrU7JD,CQFWQSfZvNRd,CQgv41CsO,CQogEjsl4Ax)
{
	if(!CQbILrU7JD || CQogEjsl4Ax)	return false;
	if(!CQFWQSfZvNRd.isObjectType(17)) 	return false;
	CQFWQSfZvNRd = sq_GetCNRDObjectToActiveObject(CQFWQSfZvNRd);
	local CQ23jwT4 = CQbILrU7JD.getSkillSubState();
	if(CQ23jwT4 != 2 || !CQFWQSfZvNRd) return false;
	
	return true;
}

function onAttack_LastGenesis(CQmZGO2JCx, CQJPnBDqTOMo, CQkyGgWhF, CQannmlH9Q8)
{
	if(!CQmZGO2JCx || CQannmlH9Q8)	return false;
	if(!CQJPnBDqTOMo.isObjectType(17)) 	return false;
	local CQ5jNs3o = CQmZGO2JCx.getSkillSubState();
	switch(CQ5jNs3o)
	{
	case 2:
		local CQw5yCobM4 = "character/atpriest/_4temptress/lastgenesis/ap_lastgenesis.nut";
		local CQZXddvMcmFX = CNSquirrelAppendage.sq_AppendAppendage(CQJPnBDqTOMo, CQmZGO2JCx, SKILL_LASTGENESIS, false, CQw5yCobM4, true);
		if(CQZXddvMcmFX)
		{
			sq_HoldAndDelayDie(CQJPnBDqTOMo, CQmZGO2JCx, true, true, true, 0, 250, ENUM_DIRECTION_NEUTRAL, CQZXddvMcmFX);
			CQmZGO2JCx.getVar("LastGenesisDamager").push_obj_vector(CQJPnBDqTOMo);
		}
		break;
	}
	
	return true;
}

function onEndCurrentAni_LastGenesis(CQzAAn8DK)
{
	if(!CQzAAn8DK) return;
	if(!CQzAAn8DK.isMyControlObject()) return;
	local CQOucELtg1C = CQzAAn8DK.getSkillSubState();
	switch(CQOucELtg1C)
	{
	case 5:
		CQzAAn8DK.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 2:
		local CQ8UXLEd = CQzAAn8DK.getVar("LastGenesisDamager").get_obj_vector(0);
		CQ8UXLEd = sq_GetCNRDObjectToActiveObject(CQ8UXLEd);
		CQzAAn8DK.sq_IntVectClear();
		CQzAAn8DK.sq_IntVectPush((CQ8UXLEd && !sq_IsGrabable(CQzAAn8DK,CQ8UXLEd)) ? 4:3);	
		CQzAAn8DK.sq_AddSetStatePacket(STATE_LASTGENESIS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 3:
	case 4:
		if(IsOnDepravitySevenSins(CQzAAn8DK))
		{
			CQzAAn8DK.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQzAAn8DK.sq_IntVectClear();
		CQzAAn8DK.sq_IntVectPush(5);
		CQzAAn8DK.sq_AddSetStatePacket(STATE_LASTGENESIS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQzAAn8DK.sq_IntVectClear();
		CQzAAn8DK.sq_IntVectPush(CQOucELtg1C + 1);
		CQzAAn8DK.sq_AddSetStatePacket(STATE_LASTGENESIS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_LastGenesis(CQYkx8nV5D)
{
	if(!CQYkx8nV5D) return;
	local CQS6XYNPU = CQYkx8nV5D.getSkillSubState();
	switch(CQS6XYNPU)
	{
	case 3:
		local CQfCeiPxSYf = CQYkx8nV5D.getVar("LastGenesisDamager").get_obj_vector(0);
		CQfCeiPxSYf = sq_GetCNRDObjectToActiveObject(CQfCeiPxSYf);
		local CQuV6Jw7 = CQYkx8nV5D.getXPos();
		local CQMFa5jZp8 = CQYkx8nV5D.getYPos();
		local CQnpkxMw9xJp = CQfCeiPxSYf ? CQfCeiPxSYf.getXPos():CQuV6Jw7;
		local CQGQJyATw = CQfCeiPxSYf ? CQfCeiPxSYf.getYPos() + 2:CQMFa5jZp8;
		
		local CQhzmFx4H6N = sq_GetCurrentAnimation(CQYkx8nV5D);
		local CQp9J35E = CQYkx8nV5D.sq_GetStateTimer();
		local CQ3NUlJmIa = CQhzmFx4H6N.getDelaySum(0,5);
		local CQqG1ri334a6 = CQhzmFx4H6N.getDelaySum(0,2);
		local CQKEiSYHy = CQhzmFx4H6N.getDelaySum(3,5);
		if(CQp9J35E > CQhzmFx4H6N.getDelaySum(0,5) && CQYkx8nV5D.getZPos() == 0) break;
		
		local CQTwRM7iXGD = sq_GetUniformVelocity(CQuV6Jw7, CQnpkxMw9xJp, CQp9J35E, CQ3NUlJmIa);
		local CQsxSjsg = sq_GetUniformVelocity(CQMFa5jZp8, CQGQJyATw, CQp9J35E, CQ3NUlJmIa);
		if(CQYkx8nV5D.isMovablePos(CQTwRM7iXGD, CQsxSjsg))
		{
			sq_setCurrentAxisPos(CQYkx8nV5D, 0, CQTwRM7iXGD);
			sq_setCurrentAxisPos(CQYkx8nV5D, 1, CQsxSjsg);
		}
		if(CQp9J35E < CQqG1ri334a6)
		{
			local CQ6dYwmMDn = sq_GetUniformVelocity(0, 200, CQp9J35E, CQqG1ri334a6);
			sq_setCurrentAxisPos(CQYkx8nV5D, 2, CQ6dYwmMDn);
		}
		else
		{
			local CQ6dYwmMDn = sq_GetUniformVelocity(200, 0, CQp9J35E - CQqG1ri334a6, CQKEiSYHy);
			sq_setCurrentAxisPos(CQYkx8nV5D, 2, CQ6dYwmMDn);
		}
		break;
	}
	local CQr98n51 = CQYkx8nV5D.getVar("LastGenesisBack").get_obj_vector(0);
	if(!CQr98n51) return;
	local CQP3JMGcKSu = CQYkx8nV5D.getObjectManager();
	local CQ1Mnbct7G = CQP3JMGcKSu.getFieldXPos(CQYkx8nV5D.getDirection() == 0 ? 400:400, ENUM_DRAWLAYER_NORMAL);
	local CQlZk8PPNmd = CQP3JMGcKSu.getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);
	CQr98n51.setCurrentPos(CQ1Mnbct7G, CQlZk8PPNmd, 0);
}

function onChangeSkillEffect_LastGenesis(CQETGF1rmxM, CQ4ln3S8B, CQQ8MTrZzZ7)
{
	if(!CQETGF1rmxM) return;
	if(CQ4ln3S8B != SKILL_LASTGENESIS) return;
	local CQLByr6s = CQQ8MTrZzZ7.readDword();
	
}

function onEndState_LastGenesis(CQlFdSJlda, CQIpAMi4eKFg)
{
	if(!CQlFdSJlda) return;
	if(CQIpAMi4eKFg != STATE_LASTGENESIS)
	{
		destroyObjectByVar(CQlFdSJlda, "LastGenesisBack");
	}
}
