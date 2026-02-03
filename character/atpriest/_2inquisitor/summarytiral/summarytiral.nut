
function checkExecutableSkill_SummaryTiral(CQmUPb958)
{
	if (!CQmUPb958) return false;
	local CQJTzoZaE7G = CQmUPb958.sq_IsUseSkill(SKILL_SUMMARYTIRAL);
	
	if (CQJTzoZaE7G)
	{
		CQmUPb958.sq_IntVectClear();
		CQmUPb958.sq_IntVectPush(sq_GetIntData(CQmUPb958, SKILL_SUMMARYTIRAL, 12) != 0 ? 1:0);
		CQmUPb958.sq_AddSetStatePacket(STATE_SUMMARYTIRAL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SummaryTiral(CQj7OKEq)
{
	if (!CQj7OKEq) return false;
	return true;
}

function onAttack_SummaryTiral(CQEVz7n4x, CQ4DZcdHJ4e, CQQoQuPo, CQLq4HwhWE)
{
	if(!CQEVz7n4x || CQLq4HwhWE)	return false;
	local CQllE4jM42fk = CQEVz7n4x.getSkillSubState();
	if(CQllE4jM42fk == 0 && CQ4DZcdHJ4e.isObjectType(17))
	{
		CQEVz7n4x.getVar("SummaryTiralCatch").setInt(0, 1);
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQ4DZcdHJ4e, "character/atpriest/_2inquisitor/essenceofphlege/ap_essenceofphlegeburn.nut"))
		{
			CQEVz7n4x.getVar("SummaryTiralCatch").setInt(0, 2);
			if(!sq_IsFixture(CQ4DZcdHJ4e))
			{
				local CQI8jz1Dn = "character/atpriest/_2inquisitor/summarytiral/ap_summarytiral.nut";
				local CQ7BEWSbAoz = CNSquirrelAppendage.sq_AppendAppendage(CQ4DZcdHJ4e, CQEVz7n4x, SKILL_SUMMARYTIRAL, false, CQI8jz1Dn, true);
				if(CQ7BEWSbAoz)
				{
					sq_HoldAndDelayDie(CQ4DZcdHJ4e, CQEVz7n4x, true, true, true, 0, 120, ENUM_DIRECTION_NEUTRAL, CQ7BEWSbAoz);
					CQEVz7n4x.getVar("SummaryTiralDamager").push_obj_vector(CQ4DZcdHJ4e);
				}
			}
		}
		CQEVz7n4x.getVar("SummaryTiralobject").push_obj_vector(CQ4DZcdHJ4e);
	}
	
	if(!IsOnHolyFlame(CQEVz7n4x)) return true;
	local CQrFhDrf = CQEVz7n4x.sq_GetBonusRateWithPassive(SKILL_SUMMARYTIRAL, STATE_SUMMARYTIRAL, 0 + CQllE4jM42fk,1.0);
	Attack_HolyFlameAdd(CQEVz7n4x, CQ4DZcdHJ4e, CQQoQuPo, CQLq4HwhWE, CQrFhDrf);		
	return true;
}

function onEndCurrentAni_SummaryTiral(CQCpG26Vov)
{
	if(!CQCpG26Vov) return;
	if(!CQCpG26Vov.isMyControlObject()) return;
	local CQcQnkJt9SMt = CQCpG26Vov.getSkillSubState();
	switch(CQcQnkJt9SMt)
	{
	case 0:
		local CQAzMeicw = CQCpG26Vov.getVar("SummaryTiralCatch").getInt(0);
		print("End next = " + CQAzMeicw)
		if(CQAzMeicw == 0)
		{
			CQCpG26Vov.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			return;
		}
		else
		{
			local CQd9uAY7Hc7 = CQCpG26Vov.getVar("SummaryTiralobject").get_obj_vector(0);
			local CQyMdN7O = sq_GetCNRDObjectToActiveObject(CQd9uAY7Hc7);
			if(CQyMdN7O && CNSquirrelAppendage.sq_IsAppendAppendage(CQyMdN7O, "character/atpriest/_2inquisitor/essenceofphlege/ap_essenceofphlegeburn.nut"))
				CQAzMeicw = 2;
			
			CQCpG26Vov.sq_IntVectClear();
			CQCpG26Vov.sq_IntVectPush(CQAzMeicw);
			CQCpG26Vov.sq_AddSetStatePacket(STATE_SUMMARYTIRAL, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	default:
		CQCpG26Vov.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onKeyFrameFlag_SummaryTiral(CQuzcaGBK, CQG25kPl)
{
	if (!CQuzcaGBK) return false;
	local CQ6NoE5scSi1 = sq_GetSkillLevel(CQuzcaGBK, SKILL_SUMMARYTIRAL);
	local CQY4wbQa1bvT = sq_GetIntData(CQuzcaGBK, SKILL_SUMMARYTIRAL, 10)/100.0;
	local CQPmg4CQa = CQuzcaGBK.getVar("aniSpeedRate").getFloat(0);
	local CQ9TFzejMqA = CQuzcaGBK.getSkillSubState();
	local CQt7gWkJ = "character/atpriest/_2inquisitor/summarytiral/ap_summarytiral.nut";
	switch(CQ9TFzejMqA)
	{
	case 0:
		switch(CQG25kPl)
		{
		case 400:
			CQuzcaGBK.sq_PlaySound("PW_SUMMARY_TIRAL_01");
			break;
		case 402:	
			CQuzcaGBK.sq_PlaySound("SUMMARY_TIRAL_STAB");
			setObjectAnimationSizeSpeed(sq_AddDrawOnlyAniFromParent(CQuzcaGBK, "character/priest/effect/animation/atsummarytiral/summarytiral_statk_eff.ani", 0, 0, 0), CQPmg4CQa, CQY4wbQa1bvT);
			break;
		case 403:	
			for(local CQBVFD1pKh = 0; CQBVFD1pKh < CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector_size(); CQBVFD1pKh++)
			{
				local CQvDb2Sngim6 = CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector(CQBVFD1pKh);
				CQvDb2Sngim6 = sq_GetCNRDObjectToActiveObject(CQvDb2Sngim6);
				if(!CQvDb2Sngim6) continue;
				local CQDoBkr1P = CNSquirrelAppendage.sq_GetAppendage(CQvDb2Sngim6, CQt7gWkJ);
				if(!CQDoBkr1P) continue;
				sq_MoveToAppendageForce(CQvDb2Sngim6, CQuzcaGBK, CQuzcaGBK, 152, 0, 0, 20, true, CQDoBkr1P);
			}
			break;
		case 404:	
			for(local CQBVFD1pKh = 0; CQBVFD1pKh < CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector_size(); CQBVFD1pKh++)
			{
				local CQvDb2Sngim6 = CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector(CQBVFD1pKh);
				CQvDb2Sngim6 = sq_GetCNRDObjectToActiveObject(CQvDb2Sngim6);
				if(!CQvDb2Sngim6) continue;
				local CQDoBkr1P = CNSquirrelAppendage.sq_GetAppendage(CQvDb2Sngim6, CQt7gWkJ);
				if(!CQDoBkr1P) continue;
				sq_MoveToAppendageForce(CQvDb2Sngim6, CQuzcaGBK, CQuzcaGBK, 151, 0, 0, 20, true, CQDoBkr1P);
			}
			break;
		}
		break;
	case 1:
		switch(CQG25kPl)
		{
		case 400:
			CQuzcaGBK.sq_PlaySound("PW_SUMMARY_TIRAL_02");
			break;
		case 402:
			setObjectAnimationSizeSpeed(sq_AddDrawOnlyAniFromParent(CQuzcaGBK, "character/priest/effect/animation/atsummarytiral/Normal/STAtk1Slash_SlashNormal.ani", 0, 0, 0), CQPmg4CQa, CQY4wbQa1bvT);
			setObjectAnimationSizeSpeed(sq_AddDrawOnlyAniFromParent(CQuzcaGBK, "character/priest/effect/animation/atsummarytiral/Normal/STAtk1Slash_SlashDodge.ani", 0, 0, 0), CQPmg4CQa, CQY4wbQa1bvT);
			break;
		case 403:	
			
			break;
		case 406:
			if(CQuzcaGBK.isMyControlObject())
				sq_SetMyShake(CQuzcaGBK, 5, 240);
			break;
		case 407:	
			
			break;
		case 408:	
			
			break;
		}
		break;
	case 2:
		switch(CQG25kPl)
		{
		case 402:
			for(local CQBVFD1pKh = 0; CQBVFD1pKh < CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector_size(); CQBVFD1pKh++)
			{
				local CQvDb2Sngim6 = CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector(CQBVFD1pKh);
				CQvDb2Sngim6 = sq_GetCNRDObjectToActiveObject(CQvDb2Sngim6);
				if(!CQvDb2Sngim6) continue;
				local CQDoBkr1P = CNSquirrelAppendage.sq_GetAppendage(CQvDb2Sngim6, CQt7gWkJ);
				if(!CQDoBkr1P) continue;
				sq_MoveToAppendageForce(CQvDb2Sngim6, CQuzcaGBK, CQuzcaGBK, 166, 0, 0, 20, true, CQDoBkr1P);
			}
			break;
		case 403:
			if(CQuzcaGBK.isMyControlObject())
				sq_SetMyShake(CQuzcaGBK, 5, 160);
			for(local CQBVFD1pKh = 0; CQBVFD1pKh < CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector_size(); CQBVFD1pKh++)
			{
				local CQvDb2Sngim6 = CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector(CQBVFD1pKh);
				CQvDb2Sngim6 = sq_GetCNRDObjectToActiveObject(CQvDb2Sngim6);
				if(!CQvDb2Sngim6) continue;
				local CQDoBkr1P = CNSquirrelAppendage.sq_GetAppendage(CQvDb2Sngim6, CQt7gWkJ);
				if(!CQDoBkr1P) continue;
				sq_MoveToAppendageForce(CQvDb2Sngim6, CQuzcaGBK, CQuzcaGBK, 153, 0, 0, 20, true, CQDoBkr1P);
			}
			break;
		case 407:
			CQuzcaGBK.sq_PlaySound("PW_SUMMARY_TIRAL_02");
			for(local CQBVFD1pKh = 0; CQBVFD1pKh < CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector_size(); CQBVFD1pKh++)
			{
				local CQvDb2Sngim6 = CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector(CQBVFD1pKh);
				CQvDb2Sngim6 = sq_GetCNRDObjectToActiveObject(CQvDb2Sngim6);
				if(!CQvDb2Sngim6) continue;
				local CQDoBkr1P = CNSquirrelAppendage.sq_GetAppendage(CQvDb2Sngim6, CQt7gWkJ);
				if(!CQDoBkr1P) continue;
				sq_MoveToAppendageForce(CQvDb2Sngim6, CQuzcaGBK, CQuzcaGBK, 213, 0, 10, 20, true, CQDoBkr1P);
			}
			break;
		case 408:
			for(local CQBVFD1pKh = 0; CQBVFD1pKh < CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector_size(); CQBVFD1pKh++)
			{
				local CQvDb2Sngim6 = CQuzcaGBK.getVar("SummaryTiralDamager").get_obj_vector(CQBVFD1pKh);
				CQvDb2Sngim6 = sq_GetCNRDObjectToActiveObject(CQvDb2Sngim6);
				if(!CQvDb2Sngim6) continue;
				local CQDoBkr1P = CNSquirrelAppendage.sq_GetAppendage(CQvDb2Sngim6, CQt7gWkJ);
				if(!CQDoBkr1P) continue;
				sq_MoveToAppendageForce(CQvDb2Sngim6, CQuzcaGBK, CQuzcaGBK, 199, 0, 50, 20, true, CQDoBkr1P);
			}
			break;
		case 409:
			if(CQuzcaGBK.isMyControlObject())
				sq_flashScreen(CQuzcaGBK,0, 80, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);	
			break;
		case 410:
			if(CQuzcaGBK.isMyControlObject())
				sq_SetMyShake(CQuzcaGBK, 5, 240);
			break;
		case 411:
			
			break;
		case 413:
			
			break;
		}
		break;
	}
	return true;
}

function onProcCon_SummaryTiral(CQdRMT5o)
{
	if(!CQdRMT5o) return;
	if(CQdRMT5o.getZPos() == 0)
		onForceUse_HolyFlame(CQdRMT5o);
}
