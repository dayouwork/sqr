
function checkExecutableSkill_ThunderSlash(CQbL2qHFzrF)
{
	if (!CQbL2qHFzrF) return false;
	local CQFOosuuHOvur = CQbL2qHFzrF.sq_IsUseSkill(SKILL_THUNDERSLASH);
	
	if (CQFOosuuHOvur)
	{
		CQbL2qHFzrF.sq_IntVectClear();
		CQbL2qHFzrF.sq_IntVectPush(0);
		CQbL2qHFzrF.sq_AddSetStatePacket(STATE_THUNDERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ThunderSlash(CQ2tRCcRf6Cq)
{
	if (!CQ2tRCcRf6Cq) return false;
	return true;
}

function onAfterSetState_ThunderSlash(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	if(substate == 0) sq_SendMessage(obj, 0, 1, 0);
}

function onEndState_ThunderSlash(obj, newState)
{
	if(!obj) return;
	if(newState != STATE_THUNDERSLASH) sq_SendMessage(obj, 0, 0, 0);
}

function onSetState_ThunderSlash(CQmbDf6Brwwzt4, CQJnvnaA3K3, CQkjBEUYv4i1y, CQa5vZR8Zq)
{
	if(!CQmbDf6Brwwzt4) return;
	local CQ5CV8VXjHPP = CQmbDf6Brwwzt4.sq_GetVectorData(CQkjBEUYv4i1y, 0);
	CQmbDf6Brwwzt4.setSkillSubState(CQ5CV8VXjHPP);
	local CQwSWvIru2lue3 = sq_GetSkillLevel(CQmbDf6Brwwzt4, SKILL_THUNDERSLASH);

	CQmbDf6Brwwzt4.sq_StopMove();
	CQmbDf6Brwwzt4.sq_ZStop();
	switch(CQ5CV8VXjHPP)
	{
	case 0:
		CQmbDf6Brwwzt4.sq_PlaySound("SW_THUNDERSLASH");
		CQmbDf6Brwwzt4.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THUNDERSLASH1);
		ChangQingMagicSword(CQmbDf6Brwwzt4, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_THUNDERSLASH1]);
		CQmbDf6Brwwzt4.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_THRUNDERSLASH1);
		CQmbDf6Brwwzt4.sq_SetCurrentAttackBonusRate(CQmbDf6Brwwzt4.sq_GetBonusRateWithPassive(SKILL_THUNDERSLASH, STATE_THUNDERSLASH, 0,1.0));
		CQmbDf6Brwwzt4.getVar("ThunderSlashDamager").clear_obj_vector();
		CQmbDf6Brwwzt4.getVar("ThunderSlash").setBool(0, false);
		CQmbDf6Brwwzt4.getVar("ThunderSlash").setBool(1, false);
		break;
	case 1:
		CQmbDf6Brwwzt4.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THUNDERSLASHDASH2);
		ChangQingMagicSword(CQmbDf6Brwwzt4, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_THUNDERSLASHDASH2]);
		local CQZi8iql7nJ = CQmbDf6Brwwzt4.sq_GetVectorData(CQkjBEUYv4i1y, 1);
		CQmbDf6Brwwzt4.getVar("pos").clear_vector();
		CQmbDf6Brwwzt4.getVar("pos").push_vector(CQmbDf6Brwwzt4.getXPos());
		CQmbDf6Brwwzt4.getVar("pos").push_vector(CQZi8iql7nJ);
		break;
	case 2:	
		CQmbDf6Brwwzt4.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THUNDERSLASHGROUND3);
		ChangQingMagicSword(CQmbDf6Brwwzt4, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_THUNDERSLASHGROUND3]);
		CQmbDf6Brwwzt4.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_THRUNDERSLASH2);
		CQmbDf6Brwwzt4.sq_SetCurrentAttackBonusRate(CQmbDf6Brwwzt4.sq_GetBonusRateWithPassive(SKILL_THUNDERSLASH, STATE_THUNDERSLASH, 1,1.0));
		sq_SetAddWeaponDamage(sq_GetCurrentAttackInfo(CQmbDf6Brwwzt4), true);
		local CQzmOJ25qFUzc = CQmbDf6Brwwzt4.sq_GetDelaySum();
		local CQOTz6DsFf = sq_GetIntData(CQmbDf6Brwwzt4, SKILL_THUNDERSLASH, 0);
		CQmbDf6Brwwzt4.setTimeEvent(1, CQzmOJ25qFUzc/CQOTz6DsFf, CQOTz6DsFf, true);
		break;
	case 3:
		CQmbDf6Brwwzt4.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THUNDERSLASHJUMP2);
		ChangQingMagicSword(CQmbDf6Brwwzt4, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_THUNDERSLASHJUMP2]);
		break;
	case 4:
		CQmbDf6Brwwzt4.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THUNDERSLASHAIR3);
		ChangQingMagicSword(CQmbDf6Brwwzt4, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_THUNDERSLASHAIR3]);
		CQmbDf6Brwwzt4.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_THRUNDERSLASH2);
		CQmbDf6Brwwzt4.sq_SetCurrentAttackBonusRate(CQmbDf6Brwwzt4.sq_GetBonusRateWithPassive(SKILL_THUNDERSLASH, STATE_THUNDERSLASH, 1,1.0));
		local CQzmOJ25qFUzc = CQmbDf6Brwwzt4.sq_GetDelaySum();
		local CQOTz6DsFf = sq_GetIntData(CQmbDf6Brwwzt4, SKILL_THUNDERSLASH, 0);
		CQmbDf6Brwwzt4.setTimeEvent(0, CQzmOJ25qFUzc/CQOTz6DsFf, CQOTz6DsFf, true);
		break;
	case 5:
		CQmbDf6Brwwzt4.sq_SetCurrentAnimation(ATSWORDMAN_ANI_THUNDERSLASH_AIR_FINISH_BODY);
		ChangQingMagicSword(CQmbDf6Brwwzt4, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_THUNDERSLASH_AIR_FINISH_BODY]);
		for(local CQVDLG3JR9E = 0; CQVDLG3JR9E < CQmbDf6Brwwzt4.getVar("ThunderSlashDamager").get_obj_vector_size(); CQVDLG3JR9E++)
		{
			local CQYoQ3FpWrhDl = CQmbDf6Brwwzt4.getVar("ThunderSlashDamager").get_obj_vector(CQVDLG3JR9E);
			CQYoQ3FpWrhDl = sq_GetCNRDObjectToActiveObject(CQYoQ3FpWrhDl);
			if(!CQYoQ3FpWrhDl) continue;
			local CQSq4lbhLO = CNSquirrelAppendage.sq_AppendAppendage(CQYoQ3FpWrhDl, CQmbDf6Brwwzt4, SKILL_THUNDERSLASH, false, "character/atswordman/1_swordmaster/thunderslash/ap_thunderslash.nut", true);
			if(CQSq4lbhLO)
			{
				sq_HoldAndDelayDie(CQYoQ3FpWrhDl, CQmbDf6Brwwzt4, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL, CQSq4lbhLO);
				sq_MoveToAppendageForce(CQYoQ3FpWrhDl, CQmbDf6Brwwzt4, CQmbDf6Brwwzt4, 100, 0, -CQmbDf6Brwwzt4.getZPos(), 50, true, CQSq4lbhLO,true);
				CQSq4lbhLO.getAppendageInfo().setValidTime(50);
			}
		}
		if(!CQmbDf6Brwwzt4.isMyControlObject()) break;
		
		local CQflpr91b6cw = CQmbDf6Brwwzt4.sq_GetIntData(SKILL_THUNDERSLASH, 7);
		if(sq_GetSkillLevel(CQmbDf6Brwwzt4, SKILL_BLUNTMASTERY) > 0)
			CQflpr91b6cw += CQmbDf6Brwwzt4.sq_GetLevelData(SKILL_BLUNTMASTERY, 1, sq_GetSkillLevel(CQmbDf6Brwwzt4, SKILL_BLUNTMASTERY))
		CQmbDf6Brwwzt4.sq_StartWrite();
		CQmbDf6Brwwzt4.sq_WriteDword(SKILL_THUNDERSLASH);
		CQmbDf6Brwwzt4.sq_WriteDword(CQmbDf6Brwwzt4.sq_GetBonusRateWithPassive(SKILL_THUNDERSLASH, STATE_THUNDERSLASH, 2,1.0));	
		CQmbDf6Brwwzt4.sq_WriteDword(CQflpr91b6cw);							
		CQmbDf6Brwwzt4.sq_SendCreatePassiveObjectPacket(24381, 0, 100, 0, -CQmbDf6Brwwzt4.getZPos());
		break;
	}
	CQmbDf6Brwwzt4.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onTimeEvent_ThunderSlash(CQu8hSZFPwZYhG, CQMBG1Eb5KE, CQnFnjnfi4g44)
{
	if(!CQu8hSZFPwZYhG) return false;
	switch(CQMBG1Eb5KE)
	{
	case 0:
		for(local CQpEFwdBVm = 0; CQpEFwdBVm < CQu8hSZFPwZYhG.getVar("ThunderSlashDamager").get_obj_vector_size(); CQpEFwdBVm++)
		{
			local CQ3abPPylHxD55 = CQu8hSZFPwZYhG.getVar("ThunderSlashDamager").get_obj_vector(CQpEFwdBVm);
			CQ3abPPylHxD55 = sq_GetCNRDObjectToActiveObject(CQ3abPPylHxD55);
			if(!CQ3abPPylHxD55) continue;
			local CQ4FAUiFNC = CQ3abPPylHxD55.getCurrentAnimation() ? sq_GetObjectHeight(CQ3abPPylHxD55)/2:20;
			if(CQ3abPPylHxD55.isInDamagableState(CQu8hSZFPwZYhG))
				sq_SendHitObjectPacket(CQu8hSZFPwZYhG, CQ3abPPylHxD55, 0, 0, CQ4FAUiFNC);
		}
		break;
	case 1:
		local CQ3abPPylHxD55 = CQu8hSZFPwZYhG.getVar("ThunderSlashDamager").get_obj_vector(0);
		CQ3abPPylHxD55 = sq_GetCNRDObjectToActiveObject(CQ3abPPylHxD55);
		if(!CQ3abPPylHxD55) break;
		local CQ4FAUiFNC = CQ3abPPylHxD55.getCurrentAnimation() ? sq_GetObjectHeight(CQ3abPPylHxD55)/2:20;
		if(CQ3abPPylHxD55.isInDamagableState(CQu8hSZFPwZYhG))
			sq_SendHitObjectPacket(CQu8hSZFPwZYhG, CQ3abPPylHxD55, 0, 0, CQ4FAUiFNC);
		
		break;
	}
	return false;
}

function onEndCurrentAni_ThunderSlash(CQHtL8Tr9wJAl)
{
	if(!CQHtL8Tr9wJAl) return;
	if(!CQHtL8Tr9wJAl.isMyControlObject()) return;
	local CQbCmGtzDYJ9b = CQHtL8Tr9wJAl.getSkillSubState();
	switch(CQbCmGtzDYJ9b)
	{
	case 0:
		if(CQHtL8Tr9wJAl.getVar("ThunderSlash").getBool(0))	
		{
			CQHtL8Tr9wJAl.sq_IntVectClear();
			CQHtL8Tr9wJAl.sq_IntVectPush(3);
			CQHtL8Tr9wJAl.sq_AddSetStatePacket(STATE_THUNDERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else if(CQHtL8Tr9wJAl.getVar("ThunderSlashDamager").get_obj_vector_size() > 0)	
		{
			local CQFS23z68y = CQHtL8Tr9wJAl.getVar("ThunderSlashDamager").get_obj_vector(0);
			CQFS23z68y = sq_GetCNRDObjectToActiveObject(CQFS23z68y);
			local CQgiol4IQVNK = CQHtL8Tr9wJAl.getXPos();
			if(CQFS23z68y) CQgiol4IQVNK = CQFS23z68y.getXPos();
			CQHtL8Tr9wJAl.sq_IntVectClear();
			CQHtL8Tr9wJAl.sq_IntVectPush(1);
			CQHtL8Tr9wJAl.sq_IntVectPush(CQgiol4IQVNK + (CQHtL8Tr9wJAl.getDirection() == 0 ? 130:-130));
			CQHtL8Tr9wJAl.sq_AddSetStatePacket(STATE_THUNDERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQHtL8Tr9wJAl.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 2:
		CQHtL8Tr9wJAl.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 5:
		CQHtL8Tr9wJAl.sq_IntVectClear();
		CQHtL8Tr9wJAl.sq_IntVectPush(1);
		CQHtL8Tr9wJAl.sq_IntVectPush(0);
		CQHtL8Tr9wJAl.sq_IntVectPush(0);
		CQHtL8Tr9wJAl.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQHtL8Tr9wJAl.sq_IntVectClear();
		CQHtL8Tr9wJAl.sq_IntVectPush(CQbCmGtzDYJ9b + 1);
		CQHtL8Tr9wJAl.sq_AddSetStatePacket(STATE_THUNDERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_ThunderSlash(CQomgrGQMxWOcV, CQ2TDSykcI6, CQm7v19KsXEiY, CQJVBjZpgl)
{
	if(!CQomgrGQMxWOcV || CQJVBjZpgl)	return false;
	if(!CQ2TDSykcI6.isObjectType(17)) 	return false;
	local CQkDvwEUtaDx = CQomgrGQMxWOcV.getSkillSubState();
	
	switch(CQkDvwEUtaDx)
	{
	case 0:
		if(sq_IsGrabable(CQomgrGQMxWOcV,CQ2TDSykcI6) && !sq_IsFixture(CQ2TDSykcI6))
		{
			CQomgrGQMxWOcV.getVar("ThunderSlash").setBool(0, true);
			CQomgrGQMxWOcV.getVar("ThunderSlashDamager").push_obj_vector(CQ2TDSykcI6);
			
			CQomgrGQMxWOcV.getVar("ThunderSlash").setBool(1, true);	
			local CQaoBPn243cflA = CNSquirrelAppendage.sq_AppendAppendage(CQ2TDSykcI6, CQomgrGQMxWOcV, SKILL_THUNDERSLASH, false, "character/atswordman/1_swordmaster/thunderslash/ap_thunderslash.nut", true);
			if(CQaoBPn243cflA)
			{
				sq_HoldAndDelayDie(CQ2TDSykcI6, CQomgrGQMxWOcV, true, true, false, 100, 100, ENUM_DIRECTION_NEUTRAL, CQaoBPn243cflA);
				sq_MoveToAppendageForce(CQ2TDSykcI6, CQomgrGQMxWOcV, CQomgrGQMxWOcV, 100, 0, 150, 150, true, CQaoBPn243cflA,true);
				CQaoBPn243cflA.getAppendageInfo().setValidTime(1000);
			}
		}
		else	
		{
			CQomgrGQMxWOcV.getVar("ThunderSlashDamager").clear_obj_vector();
			CQomgrGQMxWOcV.getVar("ThunderSlashDamager").push_obj_vector(CQ2TDSykcI6);
		}
		break;
	}

	return true;
}

function onProc_ThunderSlash(CQ5QWBfFnkZ)
{
	if(!CQ5QWBfFnkZ) return;
	local CQwz8gCuApQZz = CQ5QWBfFnkZ.getSkillSubState();
	switch(CQwz8gCuApQZz)
	{
	case 1:
		local CQL9OmeRT12Ahw = sq_GetUniformVelocity(CQ5QWBfFnkZ.getVar("pos").get_vector(0), CQ5QWBfFnkZ.getVar("pos").get_vector(1), CQ5QWBfFnkZ.sq_GetStateTimer(), 100);
		if(CQ5QWBfFnkZ.isMovablePos(CQL9OmeRT12Ahw, CQ5QWBfFnkZ.getYPos()))
			sq_setCurrentAxisPos(CQ5QWBfFnkZ, 0, CQL9OmeRT12Ahw);
		if(CQ5QWBfFnkZ.sq_GetStateTimer() > 100 && CQ5QWBfFnkZ.isMyControlObject())
		{
			CQ5QWBfFnkZ.sq_IntVectClear();
			CQ5QWBfFnkZ.sq_IntVectPush(2);
			CQ5QWBfFnkZ.sq_AddSetStatePacket(STATE_THUNDERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 3:
		local CQlNzskBobu = sq_GetUniformVelocity(0, 150, CQ5QWBfFnkZ.sq_GetStateTimer(), 100);
		sq_setCurrentAxisPos(CQ5QWBfFnkZ, 2, CQlNzskBobu);
		if(CQ5QWBfFnkZ.sq_GetStateTimer() > 150 && CQ5QWBfFnkZ.isMyControlObject())
		{
			CQ5QWBfFnkZ.sq_IntVectClear();
			CQ5QWBfFnkZ.sq_IntVectPush(4);
			CQ5QWBfFnkZ.sq_AddSetStatePacket(STATE_THUNDERSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

function onProcCon_ThunderSlash(CQIGZC1ABi9Q4)
{
	if(!CQIGZC1ABi9Q4) return;
	useDrawSwordSkillCount(CQIGZC1ABi9Q4, CQIGZC1ABi9Q4.getCurrentSkillIndex());	
}


function ChangQingATSwordmanFun1ThunderSlash(CQCHldSYwN, CQcaLnr9HYTR5V)
{
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQCHldSYwN, 37), CQcaLnr9HYTR5V.readDword());
	sq_SetAddWeaponDamage(sq_GetCustomAttackInfo(CQCHldSYwN, 37), true);
	sq_SetCurrentAttackInfoFromCustomIndex(CQCHldSYwN, 37);
	
	sq_ChangeDrawLayer(CQCHldSYwN, 2);
	local CQAeQETPYtH = CQCHldSYwN.getCustomAnimation(46);
	local CQdc4LJrIVbZ6 = CQcaLnr9HYTR5V.readDword() / 100.0;
	CQAeQETPYtH.setImageRateFromOriginal(CQdc4LJrIVbZ6, CQdc4LJrIVbZ6);
	CQAeQETPYtH.setAutoLayerWorkAnimationAddSizeRate(CQdc4LJrIVbZ6);
	sq_SetAttackBoundingBoxSizeRate(CQAeQETPYtH, CQdc4LJrIVbZ6, CQdc4LJrIVbZ6, CQdc4LJrIVbZ6);
	CQCHldSYwN.setCurrentAnimation(CQAeQETPYtH);
	sq_AddDrawOnlyAniFromParent(CQCHldSYwN, "passiveobject/changqing_751675335_new/atswordman/animation/atillusionblade/bluntmasterysub/illusionbladedust.ani", 0 ,0 ,0);
	if(CQCHldSYwN.isMyControlObject())
		sq_SetMyShake(CQCHldSYwN, 3, 200);
}


function ChangQingATSwordmanFun3ThunderSlash(CQyfp8iz3x)
{
	if(CQyfp8iz3x.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQyfp8iz3x);
}
