
function checkExecutableSkill_HelmShot(CQYV5Mn)
{
	if (!CQYV5Mn) return false;
	local CQSDwjdRn = CQYV5Mn.sq_IsUseSkill(SKILL_HELMSHOT);

	if (CQSDwjdRn)
	{
		CQYV5Mn.sq_AddSetStatePacket(STATE_HELMSHOT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_HelmShot(CQfo5wPNCXy)
{
	if (!CQfo5wPNCXy) return false;
	
	return true;
}

function onEndCurrentAni_HelmShot(CQupEOwu)
{
	if(!CQupEOwu) return;
	CQupEOwu.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onSetState_HelmShot(CQMQjBkYoe, CQhzHR1, CQp9UmSAQkG, CQ3N1srr)
{
	if(!CQMQjBkYoe) return;
	
	CQMQjBkYoe.sq_StopMove();
	CQMQjBkYoe.sq_PlaySound("R_DL_HELMSHOT");
	CQMQjBkYoe.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HELMSHOT][0]);
	CQMQjBkYoe.sq_SetCurrentAttackInfo(ATK_9_HELMSHOT);
	local CQqGuX6zcJ = CQMQjBkYoe.sq_GetBonusRateWithPassive(SKILL_HELMSHOT, -1, 2, 1.0);
	
	if(sq_GetSkillLevel(CQMQjBkYoe, SKILL_CLEAVE) > 0)
		CQMQjBkYoe.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HELMSHOT][1]);
	if(sq_GetSkillLevel(CQMQjBkYoe, SKILL_CLEAVE) > 0)
		CQMQjBkYoe.sq_SetCurrentAttackInfo(ATK_9_CLEAVEUPPER);
	if(sq_GetSkillLevel(CQMQjBkYoe, SKILL_CLEAVE) > 0)
		CQqGuX6zcJ += CQMQjBkYoe.sq_GetBonusRateWithPassive(SKILL_CLEAVE, -1, 0, 1.0);
		
	local CQKEMdJ = sq_GetLevelData(CQMQjBkYoe, SKILL_HELMSHOT, 2, sq_GetSkillLevel(CQMQjBkYoe, SKILL_HELMSHOT));
	sq_SetCurrentAttacknUpForce(sq_GetCurrentAttackInfo(CQMQjBkYoe),CQKEMdJ);
	CQMQjBkYoe.sq_SetCurrentAttackBonusRate(CQqGuX6zcJ);
	CQMQjBkYoe.sq_SetStaticMoveInfo(0, 70, 70, false);
	CQMQjBkYoe.sq_SetMoveDirection(CQMQjBkYoe.getDirection(), ENUM_DIRECTION_NEUTRAL);
	
	CQMQjBkYoe.getVar("MirageInfo").clear_vector();
	CQMQjBkYoe.getVar("MirageInfo").push_vector(CQqGuX6zcJ);
	CQMQjBkYoe.getVar("MirageInfo").push_vector(CQKEMdJ);
	
	DemonicLancerSetStaticSpeed(CQMQjBkYoe);
	CQMQjBkYoe.getVar("DemonicLancerDamagers").clear_obj_vector();
}

function onKeyFrameFlag_HelmShot(CQTwunisg, CQsxfpYQtMF)
{
	if (!CQTwunisg) return false;
	print(CQsxfpYQtMF)
	switch(CQsxfpYQtMF)
	{
	case 400:
		return true;
	case 404:
		if(CQTwunisg.isMyControlObject()) sq_SetMyShake(CQTwunisg, 1, 20);
		return true;
	}
	return true;
}

function onProcCon_HelmShot(CQ6dAL75)
{
	if(!CQ6dAL75) return;
	
	ForceUse_DemonicLancerMirage(CQ6dAL75);	
}

function onAttack_HelmShot(CQe1c8KKUy, CQXJCYq, CQxsrigj7, CQPr7HB2pWo)
{
	if(!CQe1c8KKUy) return;
	CQe1c8KKUy.getVar("DemonicLancerDamagers").push_obj_vector(CQXJCYq);
}


function po_setCustomData_HelmShot(CQ9Ye5Oo, CQtR6xQnzl)
{
	local CQB2sth = CQtR6xQnzl.readDword();			
	local CQvKTFFDf = CQtR6xQnzl.readDword();		
	local CQDLK3tyIkU = CQtR6xQnzl.readDword();			
	
    local CQROmTzY = sq_GetCustomAttackInfo(CQ9Ye5Oo, 41);
    sq_SetCurrentAttackBonusRate(CQROmTzY, CQtR6xQnzl.readDword());
	sq_SetCurrentAttacknUpForce(CQROmTzY, CQtR6xQnzl.readDword());
    sq_SetCurrentAttackInfo(CQ9Ye5Oo, CQROmTzY);
	
	local CQit2r4BbJ = CQtR6xQnzl.readFloat();			
	CQ9Ye5Oo.getVar().setFloat(0, CQit2r4BbJ);				
	if(CQ9Ye5Oo.isMyControlObject())
	{
		local CQ1bmSH = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQ1bmSH);
		sq_IntVectorPush(CQ1bmSH, CQDLK3tyIkU);
		CQ9Ye5Oo.addSetStatePacket(10, CQ1bmSH, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELMSHOT, po_setCustomData_HelmShot);


function po_setState_HelmShot(CQjh2Murk, CQE4ojd8, CQ4XRQXZ8R)
{
	local CQqADOa = CQjh2Murk.getTopCharacter();
	if(!CQqADOa) 
	{
		if(CQjh2Murk.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQjh2Murk);
		return;
	}
	
    switch(CQE4ojd8)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQjh2Murk, CQ4XRQXZ8R, CQqADOa, ANI_9_HELMSHOT_BODY + 126);
		
        break;
    case 11:
		sq_AddDrawOnlyAniFromParent(CQjh2Murk, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQjh2Murk.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQjh2Murk);
        break;
    }
	for(local CQKuvBUl = 0; CQKuvBUl < CQqADOa.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQKuvBUl++)
	{
		local CQTUBRf4xx = CQqADOa.getVar("DemonicLancerDamagers").get_obj_vector(CQKuvBUl);
		CQTUBRf4xx = sq_GetCNRDObjectToCollisionObject(CQTUBRf4xx);
		if(!CQTUBRf4xx) continue;
		sq_AddHitObject(CQjh2Murk, CQTUBRf4xx);
		CQqADOa.getVar("DemonicLancerDamagers").remove_obj_vector(CQTUBRf4xx);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELMSHOT, po_setState_HelmShot);


function po_onEndCurrentAni_HelmShot(CQskWmC)
{
	if(CQskWmC.isMyControlObject())
		CQskWmC.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELMSHOT, po_onEndCurrentAni_HelmShot);
