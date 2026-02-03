
function checkExecutableSkill_EarthPressure(CQWu7InJrfa)
{
	if (!CQWu7InJrfa) return false;
	local CQVUsVdp3thLy = CQWu7InJrfa.sq_IsUseSkill(SKILL_EARTHPRESSURE);
	
	if (CQVUsVdp3thLy)
	{
		CQWu7InJrfa.sq_AddSetStatePacket(STATE_EARTHPRESSURE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_EarthPressure(CQYkTRPjbC)
{
	if (!CQYkTRPjbC) return false;
	return true;
}

function onEndState_EarthPressure(CQS6KUe1OzcD, CQMCqakFjrZ)
{
	if(!CQS6KUe1OzcD) return;
	CQS6KUe1OzcD.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
}

function onSetState_EarthPressure(CQnSKZ1nuZQeU, CQGom9SfCT, CQhq2brDqEug, CQoloo6yFK95v)
{
	if(!CQnSKZ1nuZQeU) return;
	CQnSKZ1nuZQeU.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
	CQnSKZ1nuZQeU.sq_StopMove();
	CQnSKZ1nuZQeU.getVar("extraRate").setFloat(0, 0.0);
	CQnSKZ1nuZQeU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EARTHPRESSUREBODY);
	changQingSetAnimationATSwordman(CQnSKZ1nuZQeU, "extraRate");
	changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQnSKZ1nuZQeU, "character/swordman/effect/animation/atearthpressure/earthpressureeffect_effect.ani", 0, 0, 0), CQnSKZ1nuZQeU.getVar("aniSpeedRate").getFloat(0));
}

function onEndCurrentAni_EarthPressure(CQ28gKJY9j)
{
	if(!CQ28gKJY9j) return;
	if(!CQ28gKJY9j.isMyControlObject()) return;
	CQ28gKJY9j.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_EarthPressure(CQmBF7iVaoTD, CQJFvcYP1MHpza)
{
	if (!CQmBF7iVaoTD) return false;
	local CQkpBu7rWgb = sq_GetSkillLevel(CQmBF7iVaoTD, SKILL_EARTHPRESSURE);
	switch(CQJFvcYP1MHpza)
	{
	case 406:
		if(CQmBF7iVaoTD.isMyControlObject())
		{
			sq_flashScreen(CQmBF7iVaoTD,0, 100, 0, 102, sq_RGB(192, 192, 192), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQmBF7iVaoTD, 2, 250);
			
			CQmBF7iVaoTD.sq_StartWrite();
			CQmBF7iVaoTD.sq_WriteDword(SKILL_EARTHPRESSURE);
			CQmBF7iVaoTD.sq_WriteDword(CQmBF7iVaoTD.sq_GetBonusRateWithPassive(SKILL_EARTHPRESSURE, STATE_EARTHPRESSURE, 0,1.0));	
			CQmBF7iVaoTD.sq_WriteDword(sq_GetLevelData(CQmBF7iVaoTD, SKILL_EARTHPRESSURE, 3, CQkpBu7rWgb));			
			CQmBF7iVaoTD.sq_WriteDword(CQmBF7iVaoTD.sq_GetIntData(SKILL_EARTHPRESSURE, 0));		
			CQmBF7iVaoTD.sq_WriteFloat(CQmBF7iVaoTD.getVar("aniSpeedRate").getFloat(0));
			CQmBF7iVaoTD.sq_SendCreatePassiveObjectPacket(24381, 0, 0, -1, 0);
		}
		break;
	case 407:
		CQmBF7iVaoTD.sq_PlaySound("SW_EARTH_PRESSURE");
		break;
	}
	return true;
}


function ChangQingATSwordmanFun1EarthPressure(CQaQvHL7LuBY9, CQ5zB4qZhB)
{
	local CQw9tzgsPd55 = sq_GetCustomAttackInfo(CQaQvHL7LuBY9, 171);
	sq_SetCurrentAttackBonusRate(CQw9tzgsPd55, CQ5zB4qZhB.readDword());
	sq_SetAttackInfoHitDelayRateDamager(CQw9tzgsPd55, CQ5zB4qZhB.readDword()*0.001);
	sq_SetCurrentAttackInfo(CQaQvHL7LuBY9, CQw9tzgsPd55);
	
	setCurrentAnimationFromCutomIndex(CQaQvHL7LuBY9, 335);
	changQingATSwordmanMyAnimationS(CQaQvHL7LuBY9, CQ5zB4qZhB.readDword()*0.01);
	changQingSetFloatSizeATSwordman(CQaQvHL7LuBY9, CQ5zB4qZhB.readFloat());
}


function ChangQingATSwordmanFun3EarthPressure(CQZd8WBT5tpC5q)
{
	if(CQZd8WBT5tpC5q.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQZd8WBT5tpC5q);
}
