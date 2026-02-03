
function enableAuraEffect_AuraBodyPressedSin(CQ5EQNmB1i, CQww4hRAcFQr)
{
	local CQZxEQBcK = "character/atpriest/appendage/ap_bodypressedsintarget.nut";
	local CQzfhIO8gyi = CNSquirrelAppendage.sq_IsAppendAppendage(CQww4hRAcFQr, CQZxEQBcK);
	
	local CQO1GVlX = CQ5EQNmB1i.getParent();
	local CQ8Jhf3e59 = sq_ObjectToSQRCharacter(CQO1GVlX);

	if(!CQ8Jhf3e59)
		return;

	local CQWKGUFlUWlM = CNSquirrelAppendage.sq_AppendAppendage(CQww4hRAcFQr, CQ8Jhf3e59, SKILL_BODYPRESSEDSIN, false, CQZxEQBcK, true);
}

function disableAuraEffect_AuraBodyPressedSin(CQVInatZS, CQYWNZzsl7n)
{
	local CQSvy94q = "character/atpriest/appendage/ap_bodypressedsintarget.nut";
	CNSquirrelAppendage.sq_RemoveAppendage(CQYWNZzsl7n, CQSvy94q);
}

function isInAuraRange_AuraBodyPressedSin(CQfgdbp4dL, CQu3AobJek6l)
{
	if(!sq_IsInBattle())
		return false;
	return true;
}




function sq_AddFunctionName(CQGLcKdoJqE)
{
	CQGLcKdoJqE.sq_AddFunctionName("onStart", "onStart_appendage_BodyPressedSin")
	CQGLcKdoJqE.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BodyPressedSin")
	CQGLcKdoJqE.sq_AddFunctionName("onEnd", "onEnd_appendage_BodyPressedSin")
	CQGLcKdoJqE.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_BodyPressedSin")
	CQGLcKdoJqE.sq_AddFunctionName("proc", "proc_appendage_BodyPressedSin")
}

function onStart_appendage_BodyPressedSin(CQhOP6Xh)
{
	if(!CQhOP6Xh) return;
	local CQptxca1Ih = CQhOP6Xh.getParent();
	if(!CQptxca1Ih)
	{
		CQhOP6Xh.setValid(false);
		return;
	}
	local CQ3bXuUD3icO = sq_GetCNRDObjectToSQRCharacter(CQptxca1Ih);
	


}


function onVaildTimeEnd_appendage_BodyPressedSin(CQqheGMby)
{
	if(!CQqheGMby) return;
	if(!CQqheGMby.getParent())
	{
		CQqheGMby.setValid(false);
		return;
	}
	local CQK554AfXfq = CQqheGMby.sq_GetSourceChrTarget();
	CQqheGMby.sq_DeleteEffectFront();
}

function onEnd_appendage_BodyPressedSin(CQTXazeB)
{
	if(!CQTXazeB) return;
	if(!CQTXazeB.getParent())
	{
		CQTXazeB.setValid(false);
		return;
	}
	local CQsAkWktDV = CQTXazeB.sq_GetSourceChrTarget();
	CQTXazeB.sq_DeleteEffectFront();
}

function onAttackParent_appendage_BodyPressedSin(CQ6uJD1c8991, CQeUk2S8E, CQXkHkYOMXk, CQx6Ue7e, CQP71PK7Kw)
{
	if(!CQ6uJD1c8991) return;
	local CQJQOgP6U = CQ6uJD1c8991.getParent();
	CQJQOgP6U = sq_GetCNRDObjectToSQRCharacter(CQJQOgP6U);
	if(!CQJQOgP6U)
	{
		CQ6uJD1c8991.setValid(false);
		return;
	}
	local CQnj3DaQ = sq_GetSkillLevel(CQJQOgP6U, SKILL_FIRSTPRANA);	
	if(CQnj3DaQ < 1) return;
	local CQBoSq8T4p4 = CQJQOgP6U.sq_GetIntData(SKILL_FIRSTPRANA, 0);		
	
	if(IsInterval(CQ6uJD1c8991, CQBoSq8T4p4))
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_FIRSTPRANA);
		sq_BinaryWriteDword(sq_GetBonusRateWithPassive(CQJQOgP6U, SKILL_FIRSTPRANA, -1, 1, 1.0));
		sq_SendCreatePassiveObjectPacket(CQJQOgP6U, 24382, 0, 0, 0, -CQJQOgP6U.getZPos(), CQJQOgP6U.getDirection());
	}
}
