
function checkExecutableSkill_SoulDrain(CQeFfjNedv4c)
{
	if (!CQeFfjNedv4c) return false;
	local CQXpuwPlsyogWM = CQeFfjNedv4c.sq_IsUseSkill(SKILL_SOULDRAIN);
	
	if (CQXpuwPlsyogWM)
	{
		CQeFfjNedv4c.sq_AddSetStatePacket(STATE_SOULDRAIN, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_SoulDrain(CQ9QdOzL2VR)
{
	if (!CQ9QdOzL2VR) return false;
	return true;
}

function onSetState_SoulDrain(CQtzAB4avx, CQB9cgGqZWzD, CQvNCmu3jXKGyk, CQDGrscHAlU)
{
	if(!CQtzAB4avx) return;
	local CQRE6X6o6sMWn = sq_GetSkillLevel(CQtzAB4avx, SKILL_SOULDRAIN);

	CQtzAB4avx.sq_StopMove();
	CQtzAB4avx.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SOULDRAIN);
	CQtzAB4avx.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	
	
}

function onKeyFrameFlag_SoulDrain(CQiwsdagmL, CQ1x6nUMBk7j)
{
	if (!CQiwsdagmL) return false;
	local CQUdspfDzpa7cj = sq_GetSkillLevel(CQiwsdagmL, SKILL_SOULDRAIN);
	
	if(CQiwsdagmL.isMyControlObject())
	{
		CQiwsdagmL.sq_StartWrite();
		CQiwsdagmL.sq_WriteDword(SKILL_SOULDRAIN);
		CQiwsdagmL.sq_WriteDword(CQiwsdagmL.sq_GetBonusRateWithPassive(SKILL_SOULDRAIN, STATE_SOULDRAIN, 3,1.0));	
		CQiwsdagmL.sq_WriteDword(CQiwsdagmL.sq_GetLevelData(SKILL_SOULDRAIN, 0, CQUdspfDzpa7cj));					
		CQiwsdagmL.sq_WriteDword(CQiwsdagmL.sq_GetLevelData(SKILL_SOULDRAIN, 1, CQUdspfDzpa7cj));					
		CQiwsdagmL.sq_WriteDword(CQiwsdagmL.sq_GetLevelData(SKILL_SOULDRAIN, 4, CQUdspfDzpa7cj));					
		CQiwsdagmL.sq_WriteDword(CQiwsdagmL.sq_GetLevelData(SKILL_SOULDRAIN, 2, CQUdspfDzpa7cj));					
		CQiwsdagmL.sq_WriteDword(sq_GetIntData(CQiwsdagmL, SKILL_SOULDRAIN, 0));									
		CQiwsdagmL.sq_SendCreatePassiveObjectPacket(24381, 0, 0, -1, 0);
	}
	
	return true;
}

function onEndCurrentAni_SoulDrain(CQHMkLCvE2j)
{
	if(!CQHMkLCvE2j) return;
	if(!CQHMkLCvE2j.isMyControlObject()) return;
	CQHMkLCvE2j.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}



function ChangQingATSwordmanFun1SoulDrain(CQjJJ8sdfhFGY, CQpsmYmVriYsTN)
{
	local CQ3r2i1t3NX = CQpsmYmVriYsTN.readDword();
	local CQqWoJDxbvQbl = sq_GetCustomAttackInfo(CQjJJ8sdfhFGY, 97);
	sq_SetCurrentAttackBonusRate(CQqWoJDxbvQbl, CQ3r2i1t3NX);
	sq_SetCurrentAttackInfo(CQjJJ8sdfhFGY, CQqWoJDxbvQbl);
	CQqWoJDxbvQbl = sq_GetCustomAttackInfo(CQjJJ8sdfhFGY, 98);
	sq_SetCurrentAttackBonusRate(CQqWoJDxbvQbl, CQ3r2i1t3NX);
	CQqWoJDxbvQbl = sq_GetCustomAttackInfo(CQjJJ8sdfhFGY, 96);
	sq_SetCurrentAttackBonusRate(CQqWoJDxbvQbl, CQ3r2i1t3NX);

	CQjJJ8sdfhFGY.getVar().push_vector(CQpsmYmVriYsTN.readDword());	
	CQjJJ8sdfhFGY.getVar().push_vector(CQpsmYmVriYsTN.readDword());	
	CQjJJ8sdfhFGY.getVar().push_vector(CQpsmYmVriYsTN.readDword());	
	CQjJJ8sdfhFGY.getVar().push_vector(CQpsmYmVriYsTN.readDword());	
	CQjJJ8sdfhFGY.getVar().push_vector(CQpsmYmVriYsTN.readDword());	

	if(CQjJJ8sdfhFGY.isMyControlObject())
		CQjJJ8sdfhFGY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2SoulDrain(CQKvRkWCPy, CQTgielOkVi7, CQs3RP3wuxdBhD)
{
	switch(CQTgielOkVi7)
	{
	case 10:
		CQKvRkWCPy.sq_SetMaxHitCounterPerObject(CQKvRkWCPy.getVar().get_vector(2));	
		local CQ6LDNF6COO = CQKvRkWCPy.getCustomAnimation(196);
		sq_ClearAttackBox(CQ6LDNF6COO);
		sq_AddAttackBox(CQ6LDNF6COO, -20, -50, -5, CQKvRkWCPy.getVar().get_vector(1), 100, 205);
		CQKvRkWCPy.setCurrentAnimation(CQ6LDNF6COO);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQKvRkWCPy, 194);
		sq_SetCurrentAttackInfoFromCustomIndex(CQKvRkWCPy, 98);
		CQKvRkWCPy.setTimeEvent(0, CQKvRkWCPy.getVar().get_vector(4), CQKvRkWCPy.getVar().get_vector(0)/CQKvRkWCPy.getVar().get_vector(4), true);
		CQKvRkWCPy.setTimeEvent(1, CQKvRkWCPy.getVar().get_vector(0), 1, false);
		break;
	case 12:
		CQKvRkWCPy.stopTimeEvent(0);
		setCurrentAnimationFromCutomIndex(CQKvRkWCPy, 195);
		sq_SetCurrentAttackInfoFromCustomIndex(CQKvRkWCPy, 96);
		for(local CQeOvhvLqXls4 = 0; CQeOvhvLqXls4 < CQKvRkWCPy.getVar("damager").get_obj_vector_size(); CQeOvhvLqXls4++)
		{
			local CQXtVq8EFl = CQKvRkWCPy.getVar("damager").get_obj_vector(CQeOvhvLqXls4);
			CQXtVq8EFl = sq_GetCNRDObjectToCollisionObject(CQXtVq8EFl);
			if(!CQXtVq8EFl) continue;
			if(CQXtVq8EFl.isInDamagableState(CQKvRkWCPy))
				sq_SendHitObjectPacket(CQKvRkWCPy, CQXtVq8EFl, 0, 0, CQXtVq8EFl.getCurrentAnimation() ? CQXtVq8EFl.getObjectHeight()/2:20);
		}
		break;
	}
}


function ChangQingATSwordmanFun4SoulDrain(CQKXaA1pvicm, CQnsNe82tt, CQB4OfbH1kWlC)
{
	switch(CQnsNe82tt)
	{
	case 0:
		local CQvZ8UdUWp = 0;
		for(local CQDAIEPgL1E1 = 0; CQDAIEPgL1E1 < CQKXaA1pvicm.getVar("damager").get_obj_vector_size(); CQDAIEPgL1E1++)
		{
			local CQRulZwMhhgKK2 = CQKXaA1pvicm.getVar("damager").get_obj_vector(CQDAIEPgL1E1);
			CQRulZwMhhgKK2 = sq_GetCNRDObjectToCollisionObject(CQRulZwMhhgKK2);
			if(!CQRulZwMhhgKK2) continue;
			if(CQvZ8UdUWp > CQKXaA1pvicm.getVar().get_vector(2)) break;
			if(CQRulZwMhhgKK2.isInDamagableState(CQKXaA1pvicm))
			{
				sq_SendHitObjectPacket(CQKXaA1pvicm, CQRulZwMhhgKK2, 0, 0, CQRulZwMhhgKK2.getCurrentAnimation() ? CQRulZwMhhgKK2.getObjectHeight()/2:20);
				CQvZ8UdUWp++;
			}
		}
		break;
	case 1:
		if(CQKXaA1pvicm.isMyControlObject())
			CQKXaA1pvicm.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;
}


function ChangQingATSwordmanFun3SoulDrain(CQiUL9juAiS)
{
	local CQ1kQvMv6NcuL = CQiUL9juAiS.getState();
	switch(CQ1kQvMv6NcuL)
	{
	case 12:
		if(CQiUL9juAiS.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQiUL9juAiS);
		break;
	default:
		if(CQiUL9juAiS.isMyControlObject())
			CQiUL9juAiS.addSetStatePacket(CQ1kQvMv6NcuL + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun6SoulDrain(CQU63oAdUY, CQHCpKeAVyql, CQjS365WlV1dGM, CQEDpcH9pxu)
{
	local CQ4ohuuXdI9KH = CQU63oAdUY.getState();
    switch(CQ4ohuuXdI9KH)
    {
    case 10:
		CNSquirrelAppendage.sq_AppendAppendage(CQHCpKeAVyql, CQU63oAdUY, SKILL_SOULDRAIN, false, "character/atswordman/2_darktempler/souldrain/ap_souldrain.nut", true);
		sq_AddDrawOnlyAniFromParent(CQHCpKeAVyql, "character/swordman/effect/animation/atsouldrain/firstboom_01.ani", 0, 0, CQHCpKeAVyql.getCurrentAnimation() ? sq_GetObjectHeight(CQHCpKeAVyql)/2:20);
		if(CQU63oAdUY.getVar("damager").is_obj_vector(CQHCpKeAVyql) || !CQHCpKeAVyql.isObjectType(17)) return 0;
		CQU63oAdUY.getVar("damager").push_obj_vector(CQHCpKeAVyql);
        break;
    case 11:
		sq_AddDrawOnlyAniFromParent(CQHCpKeAVyql, "character/swordman/effect/animation/atsouldrain/loopboom_01.ani", 0, 0, CQHCpKeAVyql.getCurrentAnimation() ? sq_GetObjectHeight(CQHCpKeAVyql)/2:20);
		
		local CQQqFGYIeX = CQU63oAdUY.getTopCharacter();
		CQQqFGYIeX = sq_GetCNRDObjectToSQRCharacter(CQQqFGYIeX);
		if(CQEDpcH9pxu || !CQU63oAdUY.isMyControlObject() || !CQQqFGYIeX) break;
		local CQLlb47z2lku = CQU63oAdUY.getVar("attackCount").getInt(0);
		CQU63oAdUY.getVar("attackCount").setInt(0, CQLlb47z2lku + 1);
		if((CQLlb47z2lku + 1)%CQU63oAdUY.getVar().get_vector(3) == 0)
		{
			local  CQl8NlK6vaGouF = CQQqFGYIeX.sq_GetSkillLoad(SKILL_EVOLVE);
			if(!CQl8NlK6vaGouF) return;
			local CQIByWmKO3b = CQl8NlK6vaGouF.getRemainLoadNumber();
			if(CQIByWmKO3b + 1 <= CQQqFGYIeX.sq_GetLevelData(SKILL_EVOLVE, 0, sq_GetSkillLevel(CQQqFGYIeX, SKILL_EVOLVE)))
			{
				CQl8NlK6vaGouF.increaseLoadCount(1);
				sq_BinaryStartWrite();
				sq_SendChangeSkillEffectPacket(CQQqFGYIeX, SKILL_EVOLVE);
			}
			
		}
        break;
    case 12:
		sq_AddDrawOnlyAniFromParent(CQHCpKeAVyql, "character/swordman/effect/animation/atsouldrain/lastboom_02.ani", 0, 0, CQHCpKeAVyql.getCurrentAnimation() ? sq_GetObjectHeight(CQHCpKeAVyql)/2:20);
		break;
    }
    return 0;
}


