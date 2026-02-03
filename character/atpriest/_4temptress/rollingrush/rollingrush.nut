
function checkExecutableSkill_RollingRush(CQWiLhMYsDJd)
{
	if (!CQWiLhMYsDJd) return false;
	local CQVmQQA81 = CQWiLhMYsDJd.sq_IsUseSkill(SKILL_ROLLINGRUSH);
	
	if (CQVmQQA81)
	{
		CQWiLhMYsDJd.sq_IntVectClear();
		CQWiLhMYsDJd.sq_IntVectPush(CQWiLhMYsDJd.getZPos() > 10 ? 1:0);
		CQWiLhMYsDJd.sq_AddSetStatePacket(STATE_ROLLINGRUSH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RollingRush(CQYq4IePYvB)
{
	if (!CQYq4IePYvB) return false;
	return true;
}

function onSetState_RollingRush(CQSlpVkr, CQZEYj9eqK2p, CQmUaN5Zq1g, CQMFnaYs6)
{
	if(!CQSlpVkr) return;
	local CQnpGZ7Qm6S = CQSlpVkr.sq_GetVectorData(CQmUaN5Zq1g, 0);
	CQSlpVkr.setSkillSubState(CQnpGZ7Qm6S);
	local CQGQb9K4 = sq_GetSkillLevel(CQSlpVkr, SKILL_ROLLINGRUSH);

	CQSlpVkr.sq_StopMove();
	CQSlpVkr.sq_ZStop();
	switch(CQnpGZ7Qm6S)
	{
	case 0:
		if(IsOnDepravitySevenSins(CQSlpVkr))
			CQSlpVkr.setCurrentAnimation(CQSlpVkr.getVar().GetAnimationMap("atrollingrush_d_ready_body", "character/priest/atanimation/atrollingrush_d_ready_body.ani"));
		else
			CQSlpVkr.sq_SetCurrentAnimation(ANI_6_ATROLLINGRUSH_READY_BODY);
		
		local CQhzNboJza = CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 0);
		CQSlpVkr.getVar("RollingRushCount").setInt(0, CQhzNboJza);
		break;
	case 1:
		CQSlpVkr.sq_PlaySound("ROLLINGRUSH");
		if(IsOnDepravitySevenSins(CQSlpVkr))
			CQSlpVkr.setCurrentAnimation(CQSlpVkr.getVar().GetAnimationMap("atrollingrush_d_hit_01_body", "character/priest/atanimation/atrollingrush_d_hit_01_body.ani"));
		else
			CQSlpVkr.sq_SetCurrentAnimation(ANI_6_ATROLLINGRUSH_HIT_01_BODY);
		
		sq_Rewind(sq_GetCurrentAnimation(CQSlpVkr));
		CQSlpVkr.sq_SetCurrentAttackInfo(ATK_ROLLONGRUSH);
		local CQp9yovpE4qX = CQSlpVkr.sq_GetBonusRateWithPassive(SKILL_ROLLINGRUSH, STATE_ROLLINGRUSH, 0,1.0);
		CQSlpVkr.sq_SetCurrentAttackBonusRate(CQp9yovpE4qX);
		
		local CQ3NdK8hf = CQSlpVkr.sq_GetInputDirection(0) == CQSlpVkr.getDirection() ? CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 7):CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 3);
		local CQqGA7I1epu = sq_GetDistancePos(CQSlpVkr.getXPos(), CQSlpVkr.getDirection(), CQSlpVkr.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQSlpVkr.getDirection()) ? 0:CQ3NdK8hf);
		CQSlpVkr.getVar("RollingRushPos").clear_vector();
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getXPos());
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQqGA7I1epu);
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getZPos());
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getZPos() > 5 ? CQSlpVkr.getZPos():35);
		
		if(sq_getVectorSize(CQmUaN5Zq1g) == 2)	
		{
			local CQhzNboJza = CQSlpVkr.getVar("RollingRushCount").getInt(0);
			CQSlpVkr.getVar("RollingRushCount").setInt(0, CQhzNboJza - 1);
		}
		else
			CQSlpVkr.getVar("RollingRushCount").setInt(0, CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 0));
		
		if(CQSlpVkr.getZPos() == 0)
			sq_AddDrawOnlyAniFromParent(CQSlpVkr, "character/priest/effect/animation/atrollingrush/atrollingrush_start_dust01.ani", 0 ,0 ,0);
		break;
	case 2:
		if(IsOnDepravitySevenSins(CQSlpVkr))
			CQSlpVkr.setCurrentAnimation(CQSlpVkr.getVar().GetAnimationMap("atrollingrush_d_hit_02_body", "character/priest/atanimation/atrollingrush_d_hit_02_body.ani"));
		else
			CQSlpVkr.sq_SetCurrentAnimation(ANI_6_ATROLLINGRUSH_HIT_02_BODY);
		
		sq_Rewind(sq_GetCurrentAnimation(CQSlpVkr));
		CQSlpVkr.sq_SetCurrentAttackInfo(ATK_ROLLONGRUSH_FRONT);
		local CQp9yovpE4qX = CQSlpVkr.sq_GetBonusRateWithPassive(SKILL_ROLLINGRUSH, STATE_ROLLINGRUSH, 0,1.0);
		CQSlpVkr.sq_SetCurrentAttackBonusRate(CQp9yovpE4qX);
		local CQ3NdK8hf = CQSlpVkr.sq_GetInputDirection(0) == CQSlpVkr.getDirection() ? CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 7):CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 3);
		local CQqGA7I1epu = sq_GetDistancePos(CQSlpVkr.getXPos(), CQSlpVkr.getDirection(), CQSlpVkr.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQSlpVkr.getDirection()) ? 0:CQ3NdK8hf);
		CQSlpVkr.getVar("RollingRushPos").clear_vector();
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getXPos());
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQqGA7I1epu);
		local CQhzNboJza = CQSlpVkr.getVar("RollingRushCount").getInt(0);
		CQSlpVkr.getVar("RollingRushCount").setInt(0, CQhzNboJza - 1);
		break;
	case 3:
		if(IsOnDepravitySevenSins(CQSlpVkr))
			CQSlpVkr.setCurrentAnimation(CQSlpVkr.getVar().GetAnimationMap("atrollingrush_d_landing_body", "character/priest/atanimation/atrollingrush_d_landing_body.ani"));
		else
			CQSlpVkr.sq_SetCurrentAnimation(ANI_6_ATROLLINGRUSH_LANDING_BODY);
		
		CQSlpVkr.sq_SetCurrentAttackInfo(ATK_ROLLONGRUSH_FRONT);
		local CQp9yovpE4qX = CQSlpVkr.sq_GetBonusRateWithPassive(SKILL_ROLLINGRUSH, STATE_ROLLINGRUSH, 0,1.0);
		CQSlpVkr.sq_SetCurrentAttackBonusRate(CQp9yovpE4qX);
		
		local CQ3NdK8hf = CQSlpVkr.sq_GetInputDirection(0) == CQSlpVkr.getDirection() ? CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 7):CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 3);
		local CQqGA7I1epu = sq_GetDistancePos(CQSlpVkr.getXPos(), CQSlpVkr.getDirection(), CQSlpVkr.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQSlpVkr.getDirection()) ? 0:CQ3NdK8hf);
		CQSlpVkr.getVar("RollingRushPos").clear_vector();
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getXPos());
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQqGA7I1epu);
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getZPos());
		CQSlpVkr.getVar("RollingRushPos").push_vector(0);
		break;
	case 4:
		if(IsOnDepravitySevenSins(CQSlpVkr))
			CQSlpVkr.setCurrentAnimation(CQSlpVkr.getVar().GetAnimationMap("atrollingrush_d_finish_body", "character/priest/atanimation/atrollingrush_d_finish_body.ani"));
		else
			CQSlpVkr.sq_SetCurrentAnimation(ANI_6_ATROLLINGRUSH_FINISH_BODY);
		
		CQSlpVkr.sq_SetCurrentAttackInfo(ATK_ROLLONGRUSHFINSH);
		local CQp9yovpE4qX = CQSlpVkr.sq_GetBonusRateWithPassive(SKILL_ROLLINGRUSH, STATE_ROLLINGRUSH, 1,1.0);
		CQSlpVkr.sq_SetCurrentAttackBonusRate(CQp9yovpE4qX);
		if(CQSlpVkr.isMyControlObject())
		{
			sq_flashScreen(CQSlpVkr,0, 10, 100, 38, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQSlpVkr, 4, 200);
		}
		
		local CQ3NdK8hf = CQSlpVkr.sq_GetInputDirection(0) == CQSlpVkr.getDirection() ? CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 7):CQSlpVkr.sq_GetIntData(SKILL_ROLLINGRUSH, 3);
		local CQqGA7I1epu = sq_GetDistancePos(CQSlpVkr.getXPos(), CQSlpVkr.getDirection(), CQSlpVkr.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQSlpVkr.getDirection()) ? 0:CQ3NdK8hf);
		CQSlpVkr.getVar("RollingRushPos").clear_vector();
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQSlpVkr.getXPos());
		CQSlpVkr.getVar("RollingRushPos").push_vector(CQqGA7I1epu);
		if(!IsOnDepravitySevenSins(CQSlpVkr))
			CQSlpVkr.sq_PlaySound("PW_ROLLINGRUSH_02_2");
		sq_AddDrawOnlyAniFromParent(CQSlpVkr, "character/priest/effect/animation/atrollingrush/atrollingrush_finish_dust.ani", 0 ,0 ,0);
		break;
	}
	CQSlpVkr.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}


function onEndCurrentAni_RollingRush(CQR3UNUaraz7)
{
	if(!CQR3UNUaraz7) return;
	if(!CQR3UNUaraz7.isMyControlObject()) return;
	local CQiL1hfTK = CQR3UNUaraz7.getSkillSubState();
	local CQ1OiqC4gmm = CQR3UNUaraz7.getVar("RollingRushCount").getInt(0);
	switch(CQiL1hfTK)
	{
	case 4:
		CQR3UNUaraz7.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		CQR3UNUaraz7.sq_IntVectClear();
		CQR3UNUaraz7.sq_IntVectPush(CQ1OiqC4gmm <= 0 ? 3:2);
		CQR3UNUaraz7.sq_IntVectPush(1);
		CQR3UNUaraz7.sq_AddSetStatePacket(STATE_ROLLINGRUSH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 2:
		CQR3UNUaraz7.sq_IntVectClear();
		CQR3UNUaraz7.sq_IntVectPush(CQ1OiqC4gmm <= 0 ? 3:1);
		CQR3UNUaraz7.sq_IntVectPush(1);
		CQR3UNUaraz7.sq_AddSetStatePacket(STATE_ROLLINGRUSH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQR3UNUaraz7.sq_IntVectClear();
		CQR3UNUaraz7.sq_IntVectPush(CQiL1hfTK + 1);
		CQR3UNUaraz7.sq_IntVectPush(1);
		CQR3UNUaraz7.sq_AddSetStatePacket(STATE_ROLLINGRUSH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_RollingRush(CQUyfIsH)
{
	if(!CQUyfIsH) return;
	local CQHnSVmm51 = CQUyfIsH.getSkillSubState();
	switch(CQHnSVmm51)
	{
	case 1:
		local CQhjYfRhUn7 = CQUyfIsH.getVar("RollingRushPos").get_vector(0);
		local CQp5VUSH = CQUyfIsH.getVar("RollingRushPos").get_vector(1);
		local CQ3XYarilN = CQUyfIsH.getVar("RollingRushPos").get_vector(2);
		local CQqACZTbpYFB = CQUyfIsH.getVar("RollingRushPos").get_vector(3);
		
		local CQKur92Md = CQUyfIsH.sq_GetDelaySum();
		local CQTU7bFSe8C = CQUyfIsH.sq_GetStateTimer();
		local CQekIott2x = sq_GetUniformVelocity(CQhjYfRhUn7, CQp5VUSH, CQTU7bFSe8C, CQKur92Md);
		local CQX6lKzdYI3u = sq_GetUniformVelocity(CQ3XYarilN, CQqACZTbpYFB, CQTU7bFSe8C, CQKur92Md);
		if(CQUyfIsH.isMovablePos(CQekIott2x, CQUyfIsH.getYPos()))
		{
			sq_setCurrentAxisPos(CQUyfIsH, 0, CQekIott2x);
			sq_setCurrentAxisPos(CQUyfIsH, 2, CQX6lKzdYI3u);
		}
		break;
	case 2:
		local CQhjYfRhUn7 = CQUyfIsH.getVar("RollingRushPos").get_vector(0);
		local CQp5VUSH = CQUyfIsH.getVar("RollingRushPos").get_vector(1);
		
		local CQKur92Md = CQUyfIsH.sq_GetDelaySum();
		local CQTU7bFSe8C = CQUyfIsH.sq_GetStateTimer();
		local CQekIott2x = sq_GetUniformVelocity(CQhjYfRhUn7, CQp5VUSH, CQTU7bFSe8C, CQKur92Md);
		if(CQUyfIsH.isMovablePos(CQekIott2x, CQUyfIsH.getYPos()))
			sq_setCurrentAxisPos(CQUyfIsH, 0, CQekIott2x);
		break;
	case 4:
		local CQhjYfRhUn7 = CQUyfIsH.getVar("RollingRushPos").get_vector(0);
		local CQp5VUSH = CQUyfIsH.getVar("RollingRushPos").get_vector(1);
		local CQRNFDM3 = sq_GetCurrentAnimation(CQUyfIsH);
		local CQiGb1AEMD = CQUyfIsH.sq_GetCurrentFrameIndex(CQRNFDM3);
		
		local CQKur92Md = CQRNFDM3.getDelaySum(0, 2);
		local CQTU7bFSe8C = CQUyfIsH.sq_GetStateTimer();
		local CQekIott2x = sq_GetUniformVelocity(CQhjYfRhUn7, CQp5VUSH, CQTU7bFSe8C, CQKur92Md);
		if(CQUyfIsH.isMovablePos(CQekIott2x, CQUyfIsH.getYPos()) && CQiGb1AEMD < 3)
			sq_setCurrentAxisPos(CQUyfIsH, 0, CQekIott2x);
		break;
	case 3:
		local CQhjYfRhUn7 = CQUyfIsH.getVar("RollingRushPos").get_vector(0);
		local CQp5VUSH = CQUyfIsH.getVar("RollingRushPos").get_vector(1);
		local CQ3XYarilN = CQUyfIsH.getVar("RollingRushPos").get_vector(2);
		local CQqACZTbpYFB = CQUyfIsH.getVar("RollingRushPos").get_vector(3);
		
		local CQKur92Md = CQUyfIsH.sq_GetDelaySum();
		local CQTU7bFSe8C = CQUyfIsH.sq_GetStateTimer();
		local CQekIott2x = sq_GetUniformVelocity(CQhjYfRhUn7, CQp5VUSH, CQTU7bFSe8C, CQKur92Md);
		local CQX6lKzdYI3u = sq_GetUniformVelocity(CQ3XYarilN, CQqACZTbpYFB, CQTU7bFSe8C, CQKur92Md);
		if(CQUyfIsH.isMovablePos(CQekIott2x, CQUyfIsH.getYPos()))
		{
			sq_setCurrentAxisPos(CQUyfIsH, 0, CQekIott2x);
			sq_setCurrentAxisPos(CQUyfIsH, 2, CQX6lKzdYI3u);
		}
		break;
	}
}

function onAttack_RollingRush(CQc34Zqz1GH, CQALE9g6, CQdOjvBIsb, CQytGoOQgDec)
{
	if(!CQc34Zqz1GH || CQytGoOQgDec)	return false;
	if(!CQALE9g6.isObjectType(17)) 	return false;
	local CQNbnKl5t = CQc34Zqz1GH.getSkillSubState();
	
	return true;
}

function onKeyFrameFlag_RollingRush(CQbhG63KZYp, CQF4ncFp)
{
	if (!CQbhG63KZYp) return false;
	local CQgZMuyjS8 = sq_GetSkillLevel(CQbhG63KZYp, SKILL_ROLLINGRUSH);
	switch(CQF4ncFp)
	{
	case 400:
		sq_CreateDrawOnlyObject(CQbhG63KZYp, "character/priest/effect/animation/atrollingrush/atrollingrush_finish_background.ani", 2, true);
		return true;
	}
	return true;
}
