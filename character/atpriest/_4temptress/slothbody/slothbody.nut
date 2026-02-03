
function appendage_onStart_SlothBody(CQFMxOwG)
{
	
}

function checkExecutableSkill_SlothBody(CQgHXBjuYU)
{
	if (!CQgHXBjuYU) return false;
	local CQoaeRMRLGps = CQgHXBjuYU.sq_IsUseSkill(SKILL_SLOTHBODY);
	
	if (CQoaeRMRLGps)
	{
		CQgHXBjuYU.sq_IntVectClear();
		CQgHXBjuYU.sq_IntVectPush(0);
		CQgHXBjuYU.sq_AddSetStatePacket(STATE_SLOTHBODY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SlothBody(CQ2e5mANh)
{
	if (!CQ2e5mANh) return false;
	return true;
}

function onSetState_SlothBody(CQkcasrA, CQaYkX6Y5S, CQ5RJdJ9UdL8, CQw2kbiXS)
{
	if(!CQkcasrA) return;
	local CQZLHpYrlPM = CQkcasrA.sq_GetVectorData(CQ5RJdJ9UdL8, 0);
	CQkcasrA.setSkillSubState(CQZLHpYrlPM);
	local CQzOUL7z = sq_GetSkillLevel(CQkcasrA, SKILL_SLOTHBODY);

	switch(CQZLHpYrlPM)
	{
	case 0:
		CQkcasrA.sq_StopMove();
		CQkcasrA.sq_PlaySound(IsOnDepravitySevenSins(CQkcasrA) ? "PW_SLOTHBODY_DM_01":"R_PW_SLOTHBODY_01");
		
		CQkcasrA.setCurrentAnimation(CQkcasrA.getVar().GetAnimationMap("slothbodystep1_body", "character/priest/atanimation/slothbodystep1_body.ani"));
		sq_AddDrawOnlyAniFromParent(CQkcasrA, "character/priest/effect/animation/atslothbody/slothbodystep1effect_roseleaf.ani", 0 , 2,0);
		destroyObjectByVar(CQkcasrA, "SlothBodyPool");
		local CQOt17K6de = sq_CreateDrawOnlyObject(CQkcasrA, "character/priest/effect/animation/atslothbody/slothbodypull_floor.ani", 2, true);
		CQOt17K6de.getCurrentAnimation().setLoop(true);
		CQkcasrA.getVar("SlothBodyPool").push_obj_vector(CQOt17K6de);
		local CQ8biYmseIsu = "character/priest/effect/animation/atslothbody/slothbodypull_01.ani";
		CQOt17K6de = sq_AddDrawOnlyAniFromParent(CQkcasrA, CQ8biYmseIsu, 0 , 2,0);
		CQkcasrA.getVar("SlothBodyPool").push_obj_vector(CQOt17K6de);
		
		local CQWhRiRQJ = CQkcasrA.sq_GetIntData(SKILL_SLOTHBODY, 0);
		local CQV4SHV5vQG = CQkcasrA.sq_GetIntData(SKILL_SLOTHBODY, 0)*2;
		local CQYZY5OJ = sq_AttractToMe(CQkcasrA, CQWhRiRQJ, 0, CQV4SHV5vQG);
		CQkcasrA.getVar("SlothBody").setAppendage(0, CQYZY5OJ);
		
		local CQSPSzQp43 = "character/atpriest/_4temptress/slothbody/ap_slothbody.nut";
		local CQfyYthjyUwL = CNSquirrelAppendage.sq_AppendAppendage(CQkcasrA, CQkcasrA, SKILL_SLOTHBODY, false, CQSPSzQp43, true);
		local CQunVFF1X = CQkcasrA.sq_GetIntData(SKILL_SLOTHBODY, 2);	
		local CQMjr2tFk1o = CQfyYthjyUwL.sq_getChangeStatus("slothbody");
		if(!CQMjr2tFk1o)
			CQMjr2tFk1o = CQfyYthjyUwL.sq_AddChangeStatus("slothbody",CQkcasrA, CQkcasrA, 0, 26, false, CQunVFF1X );
		else if(CQMjr2tFk1o)
		{
			CQMjr2tFk1o.clearParameter();
			CQMjr2tFk1o.addParameter(26, false, CQunVFF1X.tofloat());
		}
		
		break;
	case 1:
		destroyObjectByVar(CQkcasrA, "SlothBodyPool");
		CQkcasrA.sq_PlaySound(IsOnDepravitySevenSins(CQkcasrA) ? "PW_SLOTHBODY_DM_02":"R_PW_SLOTHBODY_02");
		CQkcasrA.setCurrentAnimation(CQkcasrA.getVar().GetAnimationMap("slothbodyfinish_body", "character/priest/atanimation/slothbodyfinish_body.ani"));
		
		CQkcasrA.sq_SetCurrentAttackInfo(ATK_SLOTHBODYATTACK);
		local CQn57Tzn = CQkcasrA.sq_GetBonusRateWithPassive(SKILL_SLOTHBODY, STATE_SLOTHBODY, 2,1.0);
		CQkcasrA.sq_SetCurrentAttackBonusRate(CQn57Tzn);
		CQkcasrA.sq_PlaySound("SLOTHBODY_ORIGINALSIN_EXP");
		CQkcasrA.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	}
}

function onEndCurrentAni_SlothBody(CQGXIr4f8S)
{
	if(!CQGXIr4f8S) return;
	if(!CQGXIr4f8S.isMyControlObject()) return;
	local CQhAlAGBEdld = CQGXIr4f8S.getSkillSubState();
	switch(CQhAlAGBEdld)
	{
	case 1:
		CQGXIr4f8S.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQGXIr4f8S.sq_IntVectClear();
		CQGXIr4f8S.sq_IntVectPush(CQhAlAGBEdld + 1);
		CQGXIr4f8S.sq_AddSetStatePacket(STATE_SLOTHBODY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_SlothBody(CQpuKMyyM, CQKoTj9YcPU)
{
	if (!CQpuKMyyM) return false;
	local CQTqKQX8K7 = sq_GetSkillLevel(CQpuKMyyM, SKILL_SLOTHBODY);
	switch(CQKoTj9YcPU)
	{
	case 401:
		CQpuKMyyM.playSound("SLOTHBODY_ORIGINALSIN_CAST_LOOP", 10086, 0, 0,0);
		return true;
	case 404:
		if(CQpuKMyyM.isMyControlObject())
		{
			sq_flashScreen(CQpuKMyyM,10, 80, 100, 102, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQpuKMyyM, 4, 300);
		}
		return true;
	}
	return true;
}

function onProcCon_SlothBody(CQslqOaPgeWD)
{
	if(!CQslqOaPgeWD) return;
	if(CQslqOaPgeWD.getSkillSubState() > 0) return;
	
	sq_SetKeyxEnable(CQslqOaPgeWD, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQslqOaPgeWD, E_JUMP_COMMAND))
		CQslqOaPgeWD.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
	CQslqOaPgeWD.setSkillCommandEnable(SKILL_SLOTHBODY, true);
	local CQ683VUrt = CQslqOaPgeWD.sq_IsEnterSkill(SKILL_SLOTHBODY);
	sq_SetKeyxEnable(CQslqOaPgeWD, E_SKILL_COMMAND, true);
	if(CQ683VUrt != -1 || sq_IsEnterCommand(CQslqOaPgeWD, E_SKILL_COMMAND))
	{
		CQslqOaPgeWD.sq_IntVectClear();
		CQslqOaPgeWD.sq_IntVectPush(1);
		CQslqOaPgeWD.sq_AddSetStatePacket(STATE_SLOTHBODY, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
}
