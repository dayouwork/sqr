
function checkExecutableSkill_WeaponCombo(CQUwcIuVzD3ky)
{
	if (!CQUwcIuVzD3ky) return false;
	local CQEb5lrTdwJT = CQUwcIuVzD3ky.sq_IsUseSkill(SKILL_WEAPONCOMBO);
	
	if (CQEb5lrTdwJT)
	{
		CQUwcIuVzD3ky.sq_IsEnterSkillLastKeyUnits(SKILL_WEAPONCOMBO);
		CQUwcIuVzD3ky.sq_IntVectClear();
		CQUwcIuVzD3ky.sq_IntVectPush(CQUwcIuVzD3ky.getWeaponSubType()*10);
		CQUwcIuVzD3ky.sq_AddSetStatePacket(STATE_WEAPONCOMBO, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WeaponCombo(CQCcosKaiOw)
{
	if (!CQCcosKaiOw) return false;
	return true;
}

function onSetState_WeaponCombo(CQ1jwUjEqcUCU, CQyog6IqX2kxI, CQNqFcThmU, CQblby2HDFvh)
{
	if(!CQ1jwUjEqcUCU) return;
	local CQF8FGDo8MV5qx = CQ1jwUjEqcUCU.sq_GetVectorData(CQNqFcThmU, 0);
	CQ1jwUjEqcUCU.setSkillSubState(CQF8FGDo8MV5qx);
	local CQgBb4WbEve = sq_GetSkillLevel(CQ1jwUjEqcUCU, SKILL_WEAPONCOMBO);
	
	CQ1jwUjEqcUCU.sq_StopMove();
	local CQoFBlzMMS4FQ = CQF8FGDo8MV5qx%10;
	switch(CQF8FGDo8MV5qx)
	{
	case 0:
	case 1:
	case 2:
	case 3:
	case 4:
		CQ1jwUjEqcUCU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WEAPONCOMBOSHORTSWORD1 + CQoFBlzMMS4FQ);
		ChangQingMagicSword(CQ1jwUjEqcUCU, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_WEAPONCOMBOSHORTSWORD1 + CQoFBlzMMS4FQ]);
		CQ1jwUjEqcUCU.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WEAPONCOMBOSHORT01 + CQoFBlzMMS4FQ);
		break;
	case 10:
	case 11:
	case 12:
		CQ1jwUjEqcUCU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WEAPONCOMBOKATANA1_BODY + CQoFBlzMMS4FQ);
		ChangQingMagicSword(CQ1jwUjEqcUCU, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_WEAPONCOMBOKATANA1_BODY + CQoFBlzMMS4FQ]);
		CQ1jwUjEqcUCU.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WEAPONCOMBOBLADE01 + CQoFBlzMMS4FQ);
		break;
	case 20:
	case 21:
	case 22:
		CQ1jwUjEqcUCU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WEAPONCOMBOCLUB1_BODY + CQoFBlzMMS4FQ);
		ChangQingMagicSword(CQ1jwUjEqcUCU, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_WEAPONCOMBOCLUB1_BODY + CQoFBlzMMS4FQ]);
		CQ1jwUjEqcUCU.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WEAPONCOMBOBLUNT01 + CQoFBlzMMS4FQ);
		break;
	case 30:
	case 31:	
	case 32:
		CQ1jwUjEqcUCU.sq_SetCurrentAnimation(ATSWORDMAN_ANI_WEAPONCOMBOHEAVY1_BODY + CQoFBlzMMS4FQ);
		ChangQingMagicSword(CQ1jwUjEqcUCU, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_WEAPONCOMBOHEAVY1_BODY + CQoFBlzMMS4FQ]);
		CQ1jwUjEqcUCU.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_WEAPONCOMBOHEAVY01 + CQoFBlzMMS4FQ);
		if(CQF8FGDo8MV5qx == 31)
		{
			local CQ2ptW4Dc9 = CQ1jwUjEqcUCU.sq_GetVectorData(CQNqFcThmU, 1);
			CQ1jwUjEqcUCU.getVar("WeaponComboInfo").setInt(0, CQ2ptW4Dc9);
			if(CQ2ptW4Dc9 >= 200)	
				addHeavyswordmasteryBuff(CQ1jwUjEqcUCU);
		}
		break;
	}
	CQ1jwUjEqcUCU.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQ1jwUjEqcUCU), 8);	
	if(CQF8FGDo8MV5qx != 32)
		CQ1jwUjEqcUCU.sq_SetStaticMoveInfo(0, CQoFBlzMMS4FQ == 0 ? 0:50, CQoFBlzMMS4FQ == 0 ? 0:50, false);
	CQ1jwUjEqcUCU.sq_SetMoveDirection(CQ1jwUjEqcUCU.getDirection(), ENUM_DIRECTION_NEUTRAL);
		
	CQ1jwUjEqcUCU.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onProc_WeaponCombo(CQmE9SpyKcfe)
{
	if(!CQmE9SpyKcfe) return;
	if(CQmE9SpyKcfe.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQmE9SpyKcfe.getDirection()))
		CQmE9SpyKcfe.sq_SetStaticMoveInfo(0, 0, 0, false);
	else if(CQmE9SpyKcfe.sq_GetInputDirection(0) == CQmE9SpyKcfe.getDirection())
		CQmE9SpyKcfe.sq_SetStaticMoveInfo(0, 80, 80, false);
}

function onEndCurrentAni_WeaponCombo(CQJwP1bdgOAvnz)
{
	if(!CQJwP1bdgOAvnz) return;
	if(!CQJwP1bdgOAvnz.isMyControlObject()) return;
	CQJwP1bdgOAvnz.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_WeaponCombo(CQkxxk9VP7z, CQafZwZt5zK5U)
{
	if (!CQkxxk9VP7z) return false;
	local CQ51zPExns = CQkxxk9VP7z.getSkillSubState();
	local CQwJZNn7C5MF = sq_GetSkillLevel(CQkxxk9VP7z, SKILL_WEAPONCOMBO);
	local CQZswgNOTqtEY6 = CQkxxk9VP7z.getSkillSubState();
	local CQzr5qPwoE7 = CQ51zPExns%10;
	local CQOYEIeT92avR = CQ51zPExns/10;
	
	switch(CQOYEIeT92avR)
	{
	case 400:
		break;
	case 0:	
		if(CQkxxk9VP7z.isMyControlObject() && CQafZwZt5zK5U == 1)
		{
			local CQ8RjCkLwU = 4;	
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQkxxk9VP7z, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
			{
				local CQW2Hf1aHFFT = CNSquirrelAppendage.sq_GetAppendage(CQkxxk9VP7z, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut");
				CQ8RjCkLwU = CQW2Hf1aHFFT.getVar("info").get_vector(0);		
			}
			CQkxxk9VP7z.sq_StartWrite();
			CQkxxk9VP7z.sq_WriteDword(SKILL_WEAPONCOMBO);
			CQkxxk9VP7z.sq_WriteDword(CQOYEIeT92avR);	
			CQkxxk9VP7z.sq_WriteDword(CQ8RjCkLwU);		
			CQkxxk9VP7z.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	case 2:	
		CQkxxk9VP7z.sq_StopMove();
		if(CQkxxk9VP7z.isMyControlObject() && CQafZwZt5zK5U == 1)
		{
			CQkxxk9VP7z.sq_StartWrite();
			CQkxxk9VP7z.sq_WriteDword(SKILL_WEAPONCOMBO);
			CQkxxk9VP7z.sq_WriteDword(CQOYEIeT92avR);	
			CQkxxk9VP7z.sq_WriteDword(sq_GetIntData(CQkxxk9VP7z, SKILL_WEAPONCOMBO, 5));
			CQkxxk9VP7z.sq_WriteDword(sq_GetLevelData(CQkxxk9VP7z, SKILL_BLUNTMASTERY, 13, sq_GetSkillLevel(CQkxxk9VP7z, SKILL_BLUNTMASTERY)));		
			CQkxxk9VP7z.sq_WriteDword(sq_GetLevelData(CQkxxk9VP7z, SKILL_BLUNTMASTERY, 14, sq_GetSkillLevel(CQkxxk9VP7z, SKILL_BLUNTMASTERY)));		
			CQkxxk9VP7z.sq_SendCreatePassiveObjectPacket(24381, 0, 140, 0, 0);
		}
		break;
	case 3:	
		CQkxxk9VP7z.sq_StopMove();
		if(CQkxxk9VP7z.isMyControlObject() && CQafZwZt5zK5U == 1 && CQZswgNOTqtEY6 == 31)
		{
			local CQVKUnSmYMY894 = CQkxxk9VP7z.getVar("WeaponComboInfo").getInt(0);
			sq_SetMyShake(CQkxxk9VP7z, 1, 150);
			CQkxxk9VP7z.sq_StartWrite();
			CQkxxk9VP7z.sq_WriteDword(SKILL_WEAPONCOMBO);
			CQkxxk9VP7z.sq_WriteDword(CQOYEIeT92avR);	
			CQkxxk9VP7z.sq_WriteDword(CQVKUnSmYMY894 >= 200 ? (sq_GetLevelData(CQkxxk9VP7z, SKILL_HEAVYSWORDMASTERY, 13, sq_GetSkillLevel(CQkxxk9VP7z, SKILL_HEAVYSWORDMASTERY)) + 100):100);
			CQkxxk9VP7z.sq_SendCreatePassiveObjectPacket(24381, 0, 110, 0, 0);
		}
		break;
	}
	return true;
}


function onProcCon_WeaponCombo(CQfIGEc3IvXN4)
{
	if(!CQfIGEc3IvXN4) return;
	local CQuWnZ6HhS = CQfIGEc3IvXN4.getSkillSubState();
	ForceUseATSwordman(CQfIGEc3IvXN4, 169, [1,1, sq_GetIntData(CQfIGEc3IvXN4, 169, 0)], 6);	
	ForceUseATSwordman(CQfIGEc3IvXN4, SKILL_LIFTSLASH, [], STATE_LIFTSLASH);
	
	local CQMvM8Jiy93I = CQuWnZ6HhS/10;
	local CQnguvigXcitMc = CQuWnZ6HhS%10;
	local CQG3foYMUOd = sq_GetCurrentFrameIndex(CQfIGEc3IvXN4);
	if(CQMvM8Jiy93I == 3)	
	{
		if(CQnguvigXcitMc == 0)
		{
			CQfIGEc3IvXN4.setSkillCommandEnable(SKILL_WEAPONCOMBO, true);		
			local CQhZAJ8SS7OT1 = CQfIGEc3IvXN4.sq_IsEnterSkill(SKILL_WEAPONCOMBO);
			local CQpXc6Iv7w = CQfIGEc3IvXN4.isDownSkillLastKey();
			if((CQhZAJ8SS7OT1 != -1 || CQpXc6Iv7w) && CQG3foYMUOd >= 5)
			{
				CQfIGEc3IvXN4.sq_IntVectClear();
				CQfIGEc3IvXN4.sq_IntVectPush(CQuWnZ6HhS + 2);
				CQfIGEc3IvXN4.sq_AddSetStatePacket(STATE_WEAPONCOMBO, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
		else if(CQnguvigXcitMc == 2)
		{
			local CQpXc6Iv7w = CQfIGEc3IvXN4.isDownSkillLastKey();
			local CQmucygAN4nJV = CQfIGEc3IvXN4.sq_GetStateTimer();
			if(CQmucygAN4nJV > 200 || !CQpXc6Iv7w)
			{
				CQfIGEc3IvXN4.sq_IntVectClear();
				CQfIGEc3IvXN4.sq_IntVectPush(CQuWnZ6HhS - 1);
				CQfIGEc3IvXN4.sq_IntVectPush(CQmucygAN4nJV);
				CQfIGEc3IvXN4.sq_AddSetStatePacket(STATE_WEAPONCOMBO, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
	}
	else
	{
		if(CQnguvigXcitMc >= ATSWORDMAN_WEAPONCOMBO_FREAMINDEX[CQMvM8Jiy93I].len())
			return;
		
		CQfIGEc3IvXN4.setSkillCommandEnable(SKILL_WEAPONCOMBO, true);		
		local CQhZAJ8SS7OT1 = CQfIGEc3IvXN4.sq_IsEnterSkill(SKILL_WEAPONCOMBO);
		if(CQhZAJ8SS7OT1 != -1 && CQG3foYMUOd >= ATSWORDMAN_WEAPONCOMBO_FREAMINDEX[CQMvM8Jiy93I][CQnguvigXcitMc])
		{
			CQfIGEc3IvXN4.sq_IntVectClear();
			CQfIGEc3IvXN4.sq_IntVectPush(CQuWnZ6HhS + 1);
			CQfIGEc3IvXN4.sq_AddSetStatePacket(STATE_WEAPONCOMBO, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}

function onAttack_WeaponCombo(CQkke3OxJHrt, CQa66QQCR26ULL, CQ5CsO3IOnE, CQwSTVFw4FgzZ)
{
	if(!CQkke3OxJHrt || CQwSTVFw4FgzZ)	return false;
	
	onAttack_ChangeSword(CQkke3OxJHrt, CQa66QQCR26ULL, CQ5CsO3IOnE, CQwSTVFw4FgzZ, false);
	onAttack_ChangeSword(CQkke3OxJHrt, CQa66QQCR26ULL, CQ5CsO3IOnE, CQwSTVFw4FgzZ, true);
	return true;
}


function ChangQingATSwordmanFun1WeaponCombo(CQZiJRt6nM, CQzmmmxKXvc2)
{
	local CQOTJa5EkAZLEJ = CQzmmmxKXvc2.readDword();
	CQZiJRt6nM.getVar("weapon").setInt(0, CQOTJa5EkAZLEJ);
	
	if(CQOTJa5EkAZLEJ == 0)
	{
		local CQ87mXHki9p = CQzmmmxKXvc2.readDword();	
		setCurrentAnimationFromCutomIndex(CQZiJRt6nM, 16 + CQ87mXHki9p*4);
		sq_SetCurrentAttackInfoFromCustomIndex(CQZiJRt6nM, 8 + CQ87mXHki9p*4);
		local CQWV29n28cRia = CQZiJRt6nM.getParent();
		CQWV29n28cRia = sq_GetCNRDObjectToSQRCharacter(CQWV29n28cRia);
		if(CQWV29n28cRia)
			CQWV29n28cRia.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQZiJRt6nM), 8);
	}
	else if(CQOTJa5EkAZLEJ == 2)	
	{
		local CQVFibdGQO = CQZiJRt6nM.getCustomAnimation(3);
		local CQfpRpXUM6xxs8 = CQzmmmxKXvc2.readDword() / 100.0;
		CQVFibdGQO.setImageRateFromOriginal(CQfpRpXUM6xxs8, CQfpRpXUM6xxs8);
		CQVFibdGQO.setAutoLayerWorkAnimationAddSizeRate(CQfpRpXUM6xxs8);
		sq_SetAttackBoundingBoxSizeRate(CQVFibdGQO, CQfpRpXUM6xxs8, CQfpRpXUM6xxs8, CQfpRpXUM6xxs8);
		CQZiJRt6nM.setCurrentAnimation(CQVFibdGQO);
		sq_ChangeDrawLayer(CQZiJRt6nM, 2);
		CQZiJRt6nM.getVar().push_vector(CQzmmmxKXvc2.readDword());
		CQZiJRt6nM.getVar().push_vector(CQzmmmxKXvc2.readDword());
		
		sq_SetCurrentAttackInfoFromCustomIndex(CQZiJRt6nM, 6);
		local CQWV29n28cRia = CQZiJRt6nM.getParent();
		CQWV29n28cRia = sq_GetCNRDObjectToSQRCharacter(CQWV29n28cRia);
		if(CQWV29n28cRia)
			CQWV29n28cRia.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQZiJRt6nM), 8);
	}
	else if(CQOTJa5EkAZLEJ == 3)	
	{
		local CQVFibdGQO = CQZiJRt6nM.getCustomAnimation(15);
		local CQfpRpXUM6xxs8 = (CQzmmmxKXvc2.readDword() + 40) / 100.0;
		CQVFibdGQO.setImageRateFromOriginal(CQfpRpXUM6xxs8, CQfpRpXUM6xxs8);
		CQVFibdGQO.setAutoLayerWorkAnimationAddSizeRate(CQfpRpXUM6xxs8);
		sq_SetAttackBoundingBoxSizeRate(CQVFibdGQO, CQfpRpXUM6xxs8, CQfpRpXUM6xxs8, CQfpRpXUM6xxs8);
		CQZiJRt6nM.setCurrentAnimation(CQVFibdGQO);
		
		local CQGdYuAvtqyA = sq_CreateDrawOnlyObject(CQZiJRt6nM, "passiveobject/changqing_751675335_new/atswordman/animation/atweaponcombo/hit/floor_shock.ani", 2, true);
		local CQhMVHrBZH8iQ6 = CQGdYuAvtqyA.getCurrentAnimation();
		CQhMVHrBZH8iQ6.setImageRateFromOriginal(CQfpRpXUM6xxs8, CQfpRpXUM6xxs8);
		CQhMVHrBZH8iQ6.setAutoLayerWorkAnimationAddSizeRate(CQfpRpXUM6xxs8);
		
		sq_SetCurrentAttackInfoFromCustomIndex(CQZiJRt6nM, 7);
		local CQWV29n28cRia = CQZiJRt6nM.getParent();
		CQWV29n28cRia = sq_GetCNRDObjectToSQRCharacter(CQWV29n28cRia);
		if(CQWV29n28cRia)
			CQWV29n28cRia.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQZiJRt6nM), 8);
	}
}


function ChangQingATSwordmanFun3WeaponCombo(CQ3a8z2WAnjxw)
{
	if(CQ3a8z2WAnjxw.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ3a8z2WAnjxw);
}


function ChangQingATSwordmanFun6WeaponCombo(CQqeOtD8TF, CQKclDWXofvg, CQTfL27IBvC5UZ, CQs1lTKlwAw)
{
	local CQ6JLeo5H93Dk = CQqeOtD8TF.getTopCharacter();
	if(CQqeOtD8TF.getVar("weapon").getInt(0) == 0 && CQ6JLeo5H93Dk)
	{
		
		onAttack_ChangeSword(CQ6JLeo5H93Dk, CQKclDWXofvg, CQTfL27IBvC5UZ, CQs1lTKlwAw, false);
		onAttack_ChangeSword(CQ6JLeo5H93Dk, CQKclDWXofvg, CQTfL27IBvC5UZ, CQs1lTKlwAw, true);
	}
    return 0;
}
