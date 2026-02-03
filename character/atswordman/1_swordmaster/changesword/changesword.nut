
function checkExecutableSkill_ChangeSword(CQTbkoSGBu3oB)
{
	if (!CQTbkoSGBu3oB) return false;
	local CQHdyRIg9Ph5 = CQTbkoSGBu3oB.sq_IsUseSkill(SKILL_CHANGESWORD);
	
	if (CQHdyRIg9Ph5)
	{
		CQTbkoSGBu3oB.sq_IntVectClear();
		CQTbkoSGBu3oB.sq_IntVectPush(0);
		CQTbkoSGBu3oB.sq_IntVectPush(0);
		CQTbkoSGBu3oB.sq_IntVectPush(SKILL_CHANGESWORD);
		CQTbkoSGBu3oB.sq_IntVectPush(sq_GetCastTime(CQTbkoSGBu3oB, SKILL_CHANGESWORD, sq_GetSkillLevel(CQTbkoSGBu3oB, SKILL_CHANGESWORD)));
		CQTbkoSGBu3oB.sq_IntVectPush(500);
		CQTbkoSGBu3oB.sq_IntVectPush(0);
		CQTbkoSGBu3oB.sq_IntVectPush(4);
		CQTbkoSGBu3oB.sq_IntVectPush(4);
		CQTbkoSGBu3oB.sq_IntVectPush(1000);
		CQTbkoSGBu3oB.sq_IntVectPush(1000);
		CQTbkoSGBu3oB.sq_IntVectPush(-1);
		CQTbkoSGBu3oB.sq_AddSetStatePacket(STATE_THROW, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ChangeSword(CQbW8KBMim)
{
	if (!CQbW8KBMim) return false;
	return true;
}

function onSetState_ChangeSword(CQovI7OD8GFx, CQ2hlYwtQ1Y, CQU4LujdGnC3x, CQHZQHMVcDwZjO)
{
	if(!CQovI7OD8GFx) return;
	local CQjP4jAWsd3 = CQovI7OD8GFx.getThrowElement();
	local CQEyqwxx1Yiok = sq_GetSkillLevel(CQovI7OD8GFx, SKILL_CHANGESWORD);
	CQovI7OD8GFx.sq_PlaySound("SD_SW_CHANGESWORD_02");
	
	local CQ4n3P57WA = [
		["character/swordman/effect/animation/atchangesword/changesword_fire.ani"],
		["character/swordman/effect/animation/atchangesword/changesword_ice.ani"],
		["character/swordman/effect/animation/atchangesword/changesword_dark_dodge.ani", "character/swordman/effect/animation/atchangesword/changesword_dark_normal.ani"],
		["character/swordman/effect/animation/atchangesword/changesword_light.ani"]
	];
	local CQQjpBHIL8Px = CQ4n3P57WA[CQjP4jAWsd3];
	foreach(path in CQQjpBHIL8Px)
		changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQovI7OD8GFx, path, 0 ,0 ,0), 200.0*(319.0/CQovI7OD8GFx.sq_GetDelaySum().tofloat()));
	
	local CQL5hguwnxlRRr = 1.0;
	if(sq_GetSkillLevel(CQovI7OD8GFx, SKILL_BLADEMASTERY) > 0 && CQovI7OD8GFx.getWeaponSubType() == 1)	
		CQL5hguwnxlRRr += sq_GetLevelData(CQovI7OD8GFx, SKILL_BLADEMASTERY, 5, sq_GetSkillLevel(CQovI7OD8GFx, SKILL_BLADEMASTERY))*0.01;
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQovI7OD8GFx, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))	
	{
		local CQlXGqcTAIJ = CNSquirrelAppendage.sq_GetAppendage(CQovI7OD8GFx, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut");
		local CQIAbs6K66n52 = CQlXGqcTAIJ.getVar("info").get_vector(0);			
		if(CQjP4jAWsd3 != CQIAbs6K66n52)
		{
			for(local CQ7SNCsEoQ = 0; CQ7SNCsEoQ < CQovI7OD8GFx.getMyPassiveObjectCount(24381); CQ7SNCsEoQ++)
			{
				local CQriydmmBaWF = CQovI7OD8GFx.getMyPassiveObject(24381, CQ7SNCsEoQ);
				if(!CQriydmmBaWF) continue;
				if(CQriydmmBaWF.getVar("skill").get_vector(0) == SKILL_CHANGESWORD)
				{
					if(CQriydmmBaWF.isMyControlObject() && sq_GetSkillLevel(CQovI7OD8GFx, SKILL_SHORTSWORDMASTERY) > 0)		
					{
						local CQCmNnR3z36EBw = { [0] = 2, [1] = 4, [2] = 8, [3] = 6 };
						local CQcTyEVGHmE = CQlXGqcTAIJ.getVar("info").get_vector(CQCmNnR3z36EBw[CQIAbs6K66n52])*sq_GetIntData(CQovI7OD8GFx, SKILL_SHORTSWORDMASTERY, 0)*0.01;
						
						local CQA89LIifGhvN = sq_GetGlobalIntVector();
						sq_IntVectorClear(CQA89LIifGhvN);
						sq_IntVectorPush(CQA89LIifGhvN, CQIAbs6K66n52);
						sq_IntVectorPush(CQA89LIifGhvN, CQcTyEVGHmE.tointeger());	
						CQriydmmBaWF.addSetStatePacket(11, CQA89LIifGhvN, STATE_PRIORITY_AUTO, false, "");
					}
					
					CQlXGqcTAIJ.getVar("damageRate").setInt(0, sq_GetLevelData(CQovI7OD8GFx, SKILL_SHORTSWORDMASTERY, 5, sq_GetSkillLevel(CQovI7OD8GFx, SKILL_SHORTSWORDMASTERY)));
					break;
				}
			}
		}
	}
	
	local CQlXGqcTAIJ = CNSquirrelAppendage.sq_AppendAppendage(CQovI7OD8GFx, CQovI7OD8GFx, SKILL_CHANGESWORD, false, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut", false);
	if(CQlXGqcTAIJ)
	{
		CQlXGqcTAIJ.getVar("info").clear_vector();
		CQlXGqcTAIJ.getVar("info").push_vector(CQjP4jAWsd3);													
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 1, CQEyqwxx1Yiok));	
		CQlXGqcTAIJ.getVar("info").push_vector((sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 2, CQEyqwxx1Yiok)*CQL5hguwnxlRRr).tointeger());	
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 3, CQEyqwxx1Yiok));	
		CQlXGqcTAIJ.getVar("info").push_vector((sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 4, CQEyqwxx1Yiok)*CQL5hguwnxlRRr).tointeger());	
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 5, CQEyqwxx1Yiok));	
		CQlXGqcTAIJ.getVar("info").push_vector((sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 6, CQEyqwxx1Yiok)*CQL5hguwnxlRRr).tointeger());	
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 8, CQEyqwxx1Yiok));	
		CQlXGqcTAIJ.getVar("info").push_vector((sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 9, CQEyqwxx1Yiok)*CQL5hguwnxlRRr).tointeger());	
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetLevelData(CQovI7OD8GFx, SKILL_CHANGESWORD, 10, CQEyqwxx1Yiok));	
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetIntData(CQovI7OD8GFx, SKILL_CHANGESWORD, 1));					
		CQlXGqcTAIJ.getVar("info").push_vector(sq_GetIntData(CQovI7OD8GFx, SKILL_CHANGESWORD, 2));					
		
		CQlXGqcTAIJ.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQovI7OD8GFx), SKILL_CHANGESWORD, CQEyqwxx1Yiok);
		CQlXGqcTAIJ.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQlXGqcTAIJ, CQovI7OD8GFx, CQovI7OD8GFx, true);
		CQlXGqcTAIJ.setBuffIconImage(58);
	}
}

function onChangeSkillEffect_ChangeSword(CQyFxvgN2bc6, CQNpXiDuvDZVXl, CQbQwJWvZdQ)
{
	if(!CQyFxvgN2bc6) return;
	if(CQNpXiDuvDZVXl != SKILL_CHANGESWORD) return;
	CNSquirrelAppendage.sq_RemoveAppendage(CQyFxvgN2bc6, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut");
	
}



function ChangQingATSwordmanFun1ChangeSword(CQoz56l9jY, CQ29wx4AuPur)
{
	local CQmN5yGW789vDP = CQ29wx4AuPur.readDword();
	if(CQmN5yGW789vDP == 0)	
	{
		local CQJGaFyxqeI = CQoz56l9jY.getParent();
		CQJGaFyxqeI = sq_GetCNRDObjectToCharacter(CQJGaFyxqeI);
		if(!CQJGaFyxqeI && CQoz56l9jY.isMyControlObject())
		{
			sq_SendDestroyPacketPassiveObject(CQoz56l9jY);
			return;
		}
		CQoz56l9jY.setMapFollowParent(CQJGaFyxqeI);
		CQoz56l9jY.setMapFollowType(1);
		
		if(CQoz56l9jY.isMyControlObject())
			CQoz56l9jY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
}


function ChangQingATSwordmanFun2ChangeSword(CQkEj39XFIT6F, CQawHlZIx5, CQ5xUrEwaQbN)
{
	switch(CQawHlZIx5)
	{
	case 10:	
		CQkEj39XFIT6F.setCurrentAnimation(null);
		break;
	case 11:	
		local CQwd1Sn5RJVJPW = CQkEj39XFIT6F.getParent();
		CQwd1Sn5RJVJPW = sq_GetCNRDObjectToSQRCharacter(CQwd1Sn5RJVJPW);
		if(!CQwd1Sn5RJVJPW)
		{
			if(CQkEj39XFIT6F.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQkEj39XFIT6F);
			return;
		}
		CQkEj39XFIT6F.getVar("TimeStart").setBool(0, false);			
		CQkEj39XFIT6F.getVar("Time").push_vector(0, 0);				
		CQkEj39XFIT6F.getVar("ChrPos").clear_vector();
		CQkEj39XFIT6F.getVar("ChrPos").push_vector(CQkEj39XFIT6F.getXPos());		
		CQkEj39XFIT6F.getVar("ChrPos").push_vector(sq_GetDistancePos(CQwd1Sn5RJVJPW.getXPos(), CQwd1Sn5RJVJPW.getDirection(), -50));		
		CQkEj39XFIT6F.getVar("ChrPos").push_vector(CQkEj39XFIT6F.getYPos());		
		CQkEj39XFIT6F.getVar("ChrPos").push_vector(CQwd1Sn5RJVJPW.getYPos() - 1);		
		CQkEj39XFIT6F.getVar("ChrPos").push_vector(CQkEj39XFIT6F.getZPos());		
		CQkEj39XFIT6F.getVar("ChrPos").push_vector(CQwd1Sn5RJVJPW.getZPos());		
		
		CQkEj39XFIT6F.setTimeEvent(0, 30, 0, true);
		CQkEj39XFIT6F.setTimeEvent(1, 500, 0, true);	
		local CQZfi1dKr3r = sq_GetVectorData(CQ5xUrEwaQbN, 0);	
		local CQz2MjXEKU5ty = sq_GetVectorData(CQ5xUrEwaQbN, 1);	
		
		CQkEj39XFIT6F.getVar("ele").setInt(0, CQZfi1dKr3r);
		CQkEj39XFIT6F.getVar("ele").setInt(1, CQz2MjXEKU5ty);
		local CQOKuwejbG = { [0] = 29, [1] = 32, [2] = 28, [3] = 30 };
		local CQ8IfPk2P1RT = sq_GetCustomAttackInfo(CQkEj39XFIT6F, CQOKuwejbG[CQZfi1dKr3r]);
		sq_SetCurrentAttackBonusRate(CQ8IfPk2P1RT, CQz2MjXEKU5ty);
		sq_SetCurrentAttackInfo(CQkEj39XFIT6F, CQ8IfPk2P1RT);
		if(CQwd1Sn5RJVJPW.getWeaponSubType() != 0 && CQkEj39XFIT6F.isMyControlObject())
		{
			CQkEj39XFIT6F.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
			break;
		}
		setCurrentAnimationFromCutomIndex(CQkEj39XFIT6F, 154 + CQZfi1dKr3r*3);
		sq_Rewind(CQkEj39XFIT6F.getCurrentAnimation());
		
		break;
	case 12:	
		setCurrentAnimationFromCutomIndex(CQkEj39XFIT6F, 155 + CQkEj39XFIT6F.getVar("ele").getInt(0)*3);
		break;
	case 13:	
		setCurrentAnimationFromCutomIndex(CQkEj39XFIT6F, 156 + CQkEj39XFIT6F.getVar("ele").getInt(0)*3);
		sq_Rewind(CQkEj39XFIT6F.getCurrentAnimation());
		break;
	}
}


function ChangQingATSwordmanFun4ChangeSword(CQWWSB1G5bA8ee, CQVvYgSniSx, CQYgCmrRVdLJr)
{
	local CQS3rsTFlY = CQWWSB1G5bA8ee.getState();
	switch(CQVvYgSniSx)
	{
	case 1:
		local CQfL7CJuGPMy = CQWWSB1G5bA8ee.getParent();
		CQfL7CJuGPMy = sq_GetCNRDObjectToCharacter(CQfL7CJuGPMy);
		if(!CQfL7CJuGPMy && CQWWSB1G5bA8ee.isMyControlObject())
		{
			sq_SendDestroyPacketPassiveObject(CQWWSB1G5bA8ee);
			return;
		}
		
		if(!CQWWSB1G5bA8ee.isMyControlObject()) break;
		
		if(CQfL7CJuGPMy.getWeaponSubType() == 0 && CQS3rsTFlY == 10 && CNSquirrelAppendage.sq_IsAppendAppendage(CQfL7CJuGPMy, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))	
		{
			local CQuOrdiYd8yUql = CQWWSB1G5bA8ee.getVar("ele").getInt(0);			
			local CQMt6nYBse8 = { [0] = 2, [1] = 4, [2] = 8, [3] = 6 };
			local CQnbsE7A2Is9l = CQWWSB1G5bA8ee.getVar("ele").getInt(1);
			
			local CQphTLLrY5jM = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQphTLLrY5jM);
			sq_IntVectorPush(CQphTLLrY5jM, CQuOrdiYd8yUql);
			sq_IntVectorPush(CQphTLLrY5jM, CQnbsE7A2Is9l);	
			CQWWSB1G5bA8ee.addSetStatePacket(11, CQphTLLrY5jM, STATE_PRIORITY_AUTO, false, "");
		}
		else if(CQfL7CJuGPMy.getWeaponSubType() != 0 && CQS3rsTFlY == 12)
			CQWWSB1G5bA8ee.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
		else if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQfL7CJuGPMy, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut") && CQS3rsTFlY == 12)
			sq_SendDestroyPacketPassiveObject(CQWWSB1G5bA8ee);
		break;
	case 0:
		local CQfL7CJuGPMy = CQWWSB1G5bA8ee.getParent();
		CQfL7CJuGPMy = sq_GetCNRDObjectToSQRCharacter(CQfL7CJuGPMy);
		if(!CQfL7CJuGPMy)
		{
			if(CQWWSB1G5bA8ee.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQWWSB1G5bA8ee);
			return;
		}
		
			
		local CQqZqYgXhJv = CQWWSB1G5bA8ee.getXPos();
		local CQKA2iBsy3CAx = CQWWSB1G5bA8ee.getYPos();
		local CQTumJOl6U = CQWWSB1G5bA8ee.getZPos();
			
		local CQaU25Q5mG3 = sq_GetDistancePos(CQfL7CJuGPMy.getXPos(), CQfL7CJuGPMy.getDirection(), -50);	
		local CQ5moxhKBRoxT = CQfL7CJuGPMy.getYPos() - 1;
		local CQwTgyNqzb = CQfL7CJuGPMy.getZPos();
		if(CQqZqYgXhJv != CQaU25Q5mG3 || CQKA2iBsy3CAx != CQ5moxhKBRoxT || CQwTgyNqzb != CQTumJOl6U)
		{
			CQWWSB1G5bA8ee.getVar("TimeStart").setBool(0,true);					
			CQWWSB1G5bA8ee.getVar("Time").set_vector(0,sq_GetObjectTime(CQWWSB1G5bA8ee));		
			CQWWSB1G5bA8ee.getVar("ChrPos").clear_vector();
			CQWWSB1G5bA8ee.getVar("ChrPos").push_vector(CQqZqYgXhJv);		
			CQWWSB1G5bA8ee.getVar("ChrPos").push_vector(CQaU25Q5mG3);		
			CQWWSB1G5bA8ee.getVar("ChrPos").push_vector(CQKA2iBsy3CAx);		
			CQWWSB1G5bA8ee.getVar("ChrPos").push_vector(CQ5moxhKBRoxT);		
			CQWWSB1G5bA8ee.getVar("ChrPos").push_vector(CQTumJOl6U);		
			CQWWSB1G5bA8ee.getVar("ChrPos").push_vector(CQwTgyNqzb);		
		}
		else
			CQWWSB1G5bA8ee.getVar("TimeStart").setBool(0,false);
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3ChangeSword(CQZ7DFtjESP2)
{
	local CQzVv3zJfdlZgl = CQZ7DFtjESP2.getState();
	switch(CQzVv3zJfdlZgl)
	{
	case 13:
		if(CQZ7DFtjESP2.isMyControlObject())
			CQZ7DFtjESP2.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQZ7DFtjESP2.isMyControlObject())
			CQZ7DFtjESP2.addSetStatePacket(CQzVv3zJfdlZgl + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}




function ChangQingATSwordmanFun1MagicSwordUp(CQODBl5orWK, CQ8otrHnKPUi3)
{
	local CQWqBSu1v7 = CQ8otrHnKPUi3.readDword();
	local CQVlWMcDOeWx = sq_GetCustomAttackInfo(CQODBl5orWK, CQ8otrHnKPUi3.readDword());
	sq_SetCurrentAttackBonusRate(CQVlWMcDOeWx, CQ8otrHnKPUi3.readDword());
	sq_SetCurrentAttackInfo(CQODBl5orWK, CQVlWMcDOeWx);

	CQODBl5orWK.getVar().push_vector(CQ8otrHnKPUi3.readDword());	
	CQODBl5orWK.getVar().push_vector(CQ8otrHnKPUi3.readDword());	
	CQODBl5orWK.getVar().push_vector(CQ8otrHnKPUi3.readDword());	
	CQODBl5orWK.getVar().push_vector(CQ8otrHnKPUi3.readDword());	
	
	CQODBl5orWK.getVar("angle").setFloat(0, CQ8otrHnKPUi3.readFloat());
	
	if(CQODBl5orWK.isMyControlObject())
		CQODBl5orWK.addSetStatePacket(10 + 10*CQWqBSu1v7, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2MagicSwordUp(CQY88jXy4I6fNk, CQSBOwafu5a, CQfFzOUVCqhZM)
{
	switch(CQSBOwafu5a)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQY88jXy4I6fNk, 53);
		break;
	case 20:
		sq_AddDrawOnlyAniFromParent(CQY88jXy4I6fNk, "passiveobject/changqing_751675335_new/atswordman/animation/atmagicswordup/p_ice_eff_00.ani", 0, 0, 0);
		CQY88jXy4I6fNk.setTimeEvent(0, 300, 1, false);
		CQY88jXy4I6fNk.setCustomRotate(true, -CQY88jXy4I6fNk.getVar("angle").getFloat(0));
		break;
	case 21:
		setCurrentAnimationFromCutomIndex(CQY88jXy4I6fNk, 59);
		CQY88jXy4I6fNk.sq_SetMoveParticle("particle/atmagicswordupwater.ptl", 0.0, -sq_ToDegree(CQY88jXy4I6fNk.getVar("angle").getFloat(0)));
		sq_SetSpeedToMoveParticle(CQY88jXy4I6fNk, 0, 3000);
		break;
	case 22:
		setCurrentAnimationFromCutomIndex(CQY88jXy4I6fNk, 58);
		break;
	case 30:
		setCurrentAnimationFromCutomIndex(CQY88jXy4I6fNk, 52);
		break;
	case 40:
		CQY88jXy4I6fNk.setTimeEvent(0, 300, 1, false);
		sq_AddDrawOnlyAniFromParent(CQY88jXy4I6fNk, "passiveobject/changqing_751675335_new/atswordman/animation/atmagicswordup/p_light_on_01.ani", 0, 0, 0);
		break;
	case 41:
		setCurrentAnimationFromCutomIndex(CQY88jXy4I6fNk, 55);
		CQY88jXy4I6fNk.sq_SetMoveParticle( "particle/atmagicsworduplight.ptl", 0.0, 0.0);
		CQY88jXy4I6fNk.setTimeEvent(1, 1200, 1, false);
		break;
	case 42:
		setCurrentAnimationFromCutomIndex(CQY88jXy4I6fNk, 56);
		CQY88jXy4I6fNk.sq_RemoveMoveParticle();
		break;
	}
}


function ChangQingATSwordmanFun4MagicSwordUp(CQupLBfPqJ, CQMwQgCcF3cF, CQhx4ms89UXEC4)
{
	switch(CQMwQgCcF3cF)
	{
	case 0:
		if(CQupLBfPqJ.isMyControlObject())
			CQupLBfPqJ.addSetStatePacket(CQupLBfPqJ.getState() + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		if(CQupLBfPqJ.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQupLBfPqJ);
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3MagicSwordUp(CQpdQsTZaFQeJ)
{
	local CQ3M4X2e1R = CQpdQsTZaFQeJ.getState();
	switch(CQ3M4X2e1R)
	{
	case 21:
	case 41:
		if(CQpdQsTZaFQeJ.isMyControlObject())
			CQpdQsTZaFQeJ.addSetStatePacket(CQ3M4X2e1R + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQpdQsTZaFQeJ.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQpdQsTZaFQeJ);
		break;
	}
}


function ChangQingATSwordmanFun6MagicSwordUp(CQqHpdDlYbuh, CQKahnWLKS95Dx, CQTsGplag9O, CQsrnL3qtWTFF)
{
	if(!CQqHpdDlYbuh || CQsrnL3qtWTFF)	return false;
	if(!CQKahnWLKS95Dx.isObjectType(17)) 	return false;
	local CQ6YM8o35P = CQqHpdDlYbuh.getState();
	switch(CQ6YM8o35P)
	{
	case 10:
		sq_sendSetActiveStatusPacket(CQKahnWLKS95Dx, CQqHpdDlYbuh, ACTIVESTATUS_BURN, CQqHpdDlYbuh.getVar().get_vector(1).tofloat(), CQqHpdDlYbuh.getVar().get_vector(0), false, CQqHpdDlYbuh.getVar().get_vector(3), CQqHpdDlYbuh.getVar().get_vector(2));
		break;
	case 20:
	case 21:
	case 22:
		sq_sendSetActiveStatusPacket(CQKahnWLKS95Dx, CQqHpdDlYbuh, ACTIVESTATUS_FREEZE, CQqHpdDlYbuh.getVar().get_vector(1).tofloat(), CQqHpdDlYbuh.getVar().get_vector(0), false, CQqHpdDlYbuh.getVar().get_vector(3), CQqHpdDlYbuh.getVar().get_vector(2));
		break;
	case 30:
		
		break;
	case 41:
		sq_sendSetActiveStatusPacket(CQKahnWLKS95Dx, CQqHpdDlYbuh, ACTIVESTATUS_BLIND, CQqHpdDlYbuh.getVar().get_vector(1).tofloat(), CQqHpdDlYbuh.getVar().get_vector(0), false, CQqHpdDlYbuh.getVar().get_vector(3), CQqHpdDlYbuh.getVar().get_vector(2));
		if(CQqHpdDlYbuh.isMyControlObject())
			CQqHpdDlYbuh.addSetStatePacket(CQ6YM8o35P + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 42:
		sq_sendSetActiveStatusPacket(CQKahnWLKS95Dx, CQqHpdDlYbuh, ACTIVESTATUS_BLIND, CQqHpdDlYbuh.getVar().get_vector(1).tofloat(), CQqHpdDlYbuh.getVar().get_vector(0), false, CQqHpdDlYbuh.getVar().get_vector(3), CQqHpdDlYbuh.getVar().get_vector(2));
		break;
	}
	return 0;
}


function ChangQingATSwordmanFun7MagicSwordUp(CQeRyYvHU7br)
{
	local CQX2Ni8oVeBvPz = CQeRyYvHU7br.getState();
	switch(CQX2Ni8oVeBvPz)
	{
	case 21:
		if(CQeRyYvHU7br.getZPos() == 0 && CQeRyYvHU7br.isMyControlObject())
			CQeRyYvHU7br.addSetStatePacket(22, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}





