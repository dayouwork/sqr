
function getCurrentModuleDamageRate_DemonicLancer(obj)
{
	local rate = 0.0;
	
	
	rate += sq_GetLevelData(obj, SKILL_VETERAN, 0, sq_GetSkillLevel(obj, SKILL_VETERAN))*0.1;
	
	rate += sq_GetLevelData(obj, SKILL_DEMONICLANCEAWAKENING, 0, sq_GetSkillLevel(obj, SKILL_DEMONICLANCEAWAKENING))*0.1;
	
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/demoniclancer/2_vanguard/auralance/ap_auralance.nut"))
		rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/demoniclancer/2_vanguard/auralance/ap_auralance.nut").getVar("info").get_vector(0);
	
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/demoniclancer/3_dragonianlancer/manaextract/ap_manaextract.nut"))
		rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/demoniclancer/3_dragonianlancer/manaextract/ap_manaextract.nut").getVar("info").get_vector(0);
	
	
	rate += sq_GetLevelData(obj, SKILL_MIRAGESTREAM, 4, sq_GetSkillLevel(obj, SKILL_MIRAGESTREAM))*0.1;
	
	
	rate += sq_GetLevelData(obj, SKILL_FORMLESSSPEARMAN, 9, sq_GetSkillLevel(obj, SKILL_FORMLESSSPEARMAN))*0.1;
	
	
	rate += sq_GetLevelData(obj, SKILL_AFTERSENSATION, 0, sq_GetSkillLevel(obj, SKILL_AFTERSENSATION))*0.1;
	
	
	rate += sq_GetLevelData(obj, SKILL_FORCEOFSOURCE, 0, sq_GetSkillLevel(obj, SKILL_FORCEOFSOURCE))*0.1;
	
	
	rate += sq_GetLevelData(obj, SKILL_RULEROFDARKNESS, 0, sq_GetSkillLevel(obj, SKILL_RULEROFDARKNESS))*0.1;
	
	
	rate += sq_GetLevelData(obj, SKILL_DARKNESSONTHEABYSS, 0, sq_GetSkillLevel(obj, SKILL_DARKNESSONTHEABYSS))*0.1;
	
	return rate;
}



function procSkill_DemonicLancer(obj)
{
	if(!obj) return;
	
	
	if(!obj.isMyControlObject()) return;
	
	procSkill_DemonicLancerMirage(obj);	
	procSkill_ServerntLanceAdd(obj);		
	procSkill_EncroachCreate(obj);			
	return;
}


function setState_DemonicLancer(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	
	if(sq_GetSkillLevel(obj, SKILL_FORMLESSSPEARMAN) > 0)
	{
		local lastState1 = obj.getVar("chrState").getInt(0);	
		local lastState2 = obj.getVar("chrState").getInt(1);	
		obj.getVar("formlessspearmanExSpeed").setFloat(0, 0.0);
		
		if(lastState1 != state)
		{
			
			if(lastState2 == STATE_QUICKPUNTO && lastState1 == STATE_TWINPUNTO && state == STATE_TASERDRIVE)	
				obj.getVar("formlessspearmanExSpeed").setFloat(0, sq_GetLevelData(obj, SKILL_FORMLESSSPEARMAN, 8, sq_GetSkillLevel(obj, SKILL_FORMLESSSPEARMAN))*0.01);
			else if(lastState2 != STATE_QUICKPUNTO && lastState1 == STATE_TWINPUNTO && state == STATE_TASERDRIVE)	
				obj.getVar("formlessspearmanExSpeed").setFloat(0, sq_GetLevelData(obj, SKILL_FORMLESSSPEARMAN, 7, sq_GetSkillLevel(obj, SKILL_FORMLESSSPEARMAN))*0.01);
			else if(lastState1 == STATE_QUICKPUNTO && state == STATE_TWINPUNTO)										
				obj.getVar("formlessspearmanExSpeed").setFloat(0, sq_GetLevelData(obj, SKILL_FORMLESSSPEARMAN, 6, sq_GetSkillLevel(obj, SKILL_FORMLESSSPEARMAN))*0.01);
			else
				obj.getVar("formlessspearmanExSpeed").setFloat(0, 0.0);
			
			obj.getVar("chrState").setInt(1, lastState1);
		}
		obj.getVar("chrState").setInt(0, state);
	}
	
	return 0;
}


function addSetStatePacket_DemonicLancer(obj, state, datas)
{
	if(!obj) return -1;
	if(!obj.isMyControlObject()) return -1;
	
	
	if(sq_GetSkillLevel(obj, SKILL_IMPACTSMASH) > 0)
	{
		local lastState = obj.getVar("chrState").getInt(0);
		if(lastState != state)
		{
			obj.getVar("ImpactSmashValible").setBool(0, false);
		}
		
		obj.getVar("chrState").setInt(0, state);
	}
	
	local substate = obj.sq_GetVectorData(datas, 0);
	switch(state)
	{
	case 6:
		if(sq_getGrowType(obj) != 3 && obj.sq_GetVectorData(datas, 0) == 1 && obj.sq_GetVectorData(datas, 1) == 1)
		{
			local skill = sq_GetSkill(obj, SKILL_MIRAGE);
			if(skill && sq_GetSkillLevel(obj, SKILL_MIRAGE) > 0 && !skill.isInCoolTime())	
				obj.sq_AddSetStatePacket(STATE_MIRAGE, STATE_PRIORITY_IGNORE_FORCE, false);
			else
				obj.sq_AddSetStatePacket(STATE_DELANCERBACKJUMP, STATE_PRIORITY_IGNORE_FORCE, false);	
			return -1;
		}
		break;
	case 17:
		if(substate == 3)
			return -1;
		break;
	case STATE_HELMSHOT:	
		local skill = sq_GetSkill(obj, SKILL_SURROUNDBREAK);
		if(skill && !skill.isInCoolTime() && obj.sq_GetInputDirection(0) == obj.getDirection())
		{
			local IsUse = obj.sq_IsUseSkill(SKILL_SURROUNDBREAK);
			if(IsUse)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0);
				obj.sq_IntVectPush(1);
				obj.sq_AddSetStatePacket(STATE_SURROUNDBREAK, STATE_PRIORITY_IGNORE_FORCE, true);
				return -1;
			}
		}
		break;
	}
	return 1;
}


function getImmuneTypeDamgeRate_DemonicLancer(obj,damageRate, attacker)
{
	local pState = obj.getState();
	switch(pState)
	{
	case STATE_DEMONICLANCERSMASH:	
		local skill_level = sq_GetSkillLevel(obj, SKILL_IMPACTSMASH);
		local decreaseRate = obj.sq_GetLevelData(SKILL_IMPACTSMASH, 1, skill_level);
		damageRate -= decreaseRate;
		break;
	}
	
	return damageRate;
}


function getAttackCancelStartFrameSize_DemonicLancer(obj)
{
	if(!obj) return null;
	local frmSize = 3;	
	
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		frmSize = 2;
	if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
		frmSize = 2;
	if(sq_GetSkillLevel(obj, SKILL_SPEARMANSHIP) > 0)
		frmSize = 2;
	
	return frmSize;
}

function getAttackCancelStartFrame_DemonicLancer(obj, index)
{
	if(!obj) return null;
	local frm = 4;	
	local grow = sq_getGrowType(obj);
	
	if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
	{
		switch(index)
		{
		case 0:
			frm = 7;
			break;
		case 1:
			frm = 5;
			break;
		}
	}
	if(sq_GetSkillLevel(obj, SKILL_SPEARMANSHIP) > 0)
	{
		switch(index)
		{
		case 0:
			frm = 2;
			break;
		case 1:
			frm = 5;
			break;
		}
	}
	return frm;
}

function getAttackAni_DemonicLancer(obj, index)
{
    if(!obj) return null;
    local ani = obj.sq_GetAttackAni(index);
	
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_VANGUARDNORMALATKA_BODY + index);
	else if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_HUNTERSMOVESET_1HIT_BODY + index);
	else if(sq_GetSkillLevel(obj, SKILL_SPEARMANSHIP) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_SPEARMANSHIPBASICATTACK01_BODY + index);
	
    return ani;
}

function getJumpAttackAni_DemonicLancer(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = null;

	ani = obj.sq_GetJumpAttackAni();
	
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_VANGUARDJUMPATK_BODY);
	else if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
	{
		local substate = obj.getSkillSubState();
		ani = obj.sq_GetCustomAni(substate == 2 ? ANI_9_HUNTERSMOVESET_AIR2HIT_BODY:ANI_9_HUNTERSMOVESET_AIR1HIT_BODY);
	}
	else if(sq_GetSkillLevel(obj, SKILL_SPEARMANSHIP) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_SPEARMANSHIPJUMPATTACK_BODY);
	
	return ani;
}

function getDashAttackAni_DemonicLancer(obj)
{
	if(!obj) return null;

	local sq_var = obj.getVar();
	local ani = obj.sq_GetDashAttackAni();
	
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_VANGUARDDASHATK_BODY);
	else if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_HUNTERSMOVESET_DASHHIT_BODY);
	else if(sq_GetSkillLevel(obj, SKILL_SPEARMANSHIP) > 0)
		ani = obj.sq_GetCustomAni(ANI_9_SPEARMANSHIPDASHATTACK_BODY);
	
	return ani;
}


function getDefaultAttackInfo_DemonicLancer(obj, index)
{
	if(!obj) return null;
	local atk = obj.sq_GetDefaultAttackInfo(index);
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		atk = sq_GetCustomAttackInfo(obj, ATK_9_CLEAVEATTACK01 + index);
	else if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
		atk = sq_GetCustomAttackInfo(obj, ATK_9_HUNTERSMOVESETATTACK1 + index);
	
	return atk;
}

function getDashAttackInfo_DemonicLancer(obj)
{
	if(!obj) return null;
	local atk = obj.sq_GetDashAttackInfo();
	
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		atk = sq_GetCustomAttackInfo(obj, ATK_9_CLEAVEDASHATTACK);
	else if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
		atk = sq_GetCustomAttackInfo(obj, ATK_9_HUNTERSMOVESETDASHATTACK);
	
	return atk;
}

function getJumpAttackInfo_DemonicLancer(obj)
{
	if(!obj) return null;
	local atk = obj.sq_GetJumpAttackInfo();
	
	if(sq_GetSkillLevel(obj, SKILL_CLEAVE) > 0)
		atk = sq_GetCustomAttackInfo(obj, ATK_9_CLEAVEJUMPATTACK);
	else if(sq_GetSkillLevel(obj, SKILL_HUNTERSMOVESET) > 0)
		atk = sq_GetCustomAttackInfo(obj, obj.getSkillSubState() == 2 ? ATK_9_HUNTERSMOVESETJUMPATTACK2:ATK_9_HUNTERSMOVESETJUMPATTACK1);
	
	return atk;
}
