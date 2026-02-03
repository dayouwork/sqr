
function checkExecutableSkill_TaserDrive(CQTCul6O4)
{
	if (!CQTCul6O4) return false;
	local CQsSdraz = CQTCul6O4.sq_IsUseSkill(SKILL_TASERDRIVE);
	
	if (CQsSdraz)
	{
		CQTCul6O4.sq_AddSetStatePacket(STATE_TASERDRIVE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_TaserDrive(CQ6iASU6C3)
{
	if (!CQ6iASU6C3) return false;
	return true;
}

function onSetState_TaserDrive(CQemcRf, CQXTCUVQF, CQx7raIk8Rk, CQP8XZqK)
{
	if(!CQemcRf) return;
	local CQ9Be92pMD = sq_GetSkillLevel(CQemcRf, SKILL_TASERDRIVE);
	CQemcRf.getVar("MirageSub").setBool(0, false);
	
	CQemcRf.sq_StopMove();
	CQemcRf.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_TASERDRIVE][0]);
	CQemcRf.sq_SetCurrentAttackInfo(ATK_9_TASERDRIVE1_2HIT);
	CQemcRf.sq_SetCurrentAttackBonusRate(CQemcRf.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, 0,1.0));
	
	CQemcRf.getVar("MirageInfo").clear_vector();
	CQemcRf.getVar("MirageInfo").push_vector(CQemcRf.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, 0,1.0));
	CQemcRf.getVar("MirageInfo").push_vector(CQemcRf.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, 2,1.0));
	CQemcRf.getVar("MirageInfo").push_vector(CQemcRf.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, 3,1.0));
	
	DemonicLancerSetStaticSpeed(CQemcRf);
	CQemcRf.getVar("DemonicLancerDamager").clear_obj_vector();
}

function onEndCurrentAni_TaserDrive(CQtF6bD)
{
	if(!CQtF6bD) return;
	if(!CQtF6bD.isMyControlObject()) return;
	CQtF6bD.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_TaserDrive(CQBpsoW2K, CQvQkKlFgA5)
{
	local CQDxJ73u = "character/demoniclancer/effect/animation/taserdrive/";
	if (!CQBpsoW2K) return false;
	switch(CQvQkKlFgA5)
	{
	case 401:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_1_Atk.ani", 0 , 0,0);
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_1_DustTop.ani", 0 , 0,0);
		if(CQBpsoW2K.isMyControlObject())	sq_SetMyShake(CQBpsoW2K, 3, 80);
		break;
	case 402:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_1_DustBottom.ani", 0 , -1,0);
		break;
	case 404:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_2_Atk.ani", 0 , 0,0);
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_2_DustTop.ani", 0 , 0,0);
		CQBpsoW2K.resetHitObjectList();
		if(CQBpsoW2K.isMyControlObject())	sq_SetMyShake(CQBpsoW2K, 3, 80);
		break;
	case 405:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_2_DustBottom.ani", 0 , -1,0);
		break;
	case 407:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_3DustBottom_Spin.ani", 0 , -1,0);
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_3DustTop_Spin.ani", 0 , 0,0);
		break;
	case 409:	
		CQBpsoW2K.sq_SetCurrentAttackInfo(ATK_9_TASERDRIVE3HIT);
		CQBpsoW2K.sq_SetCurrentAttackBonusRate(CQBpsoW2K.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, 2,1.0));
		local CQfdmcFR5 = [
			"3Atk_Atk",
			"3Atk_Beam",
			"3Wind_Wind1",
			"3DustTop_01",
			"3DustTop_02",
			"3Wind_Wind3",
			"3DustTop_03",
			"3Wind_Wind4",
			"3Wind_Wind5"
		];
		foreach(str in CQfdmcFR5)
			sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_" + str + ".ani", 0 , 0,0);
		
		CQBpsoW2K.sq_PlaySound("DL_QUADRUPLE_DRIVE_02");
		if(CQBpsoW2K.isMyControlObject())	sq_SetMyShake(CQBpsoW2K, 7, 160);
		break;
	case 410:	
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_3Wind_Wind2.ani", 0 , 0,0);
		break;
	case 411:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_3DustBottom_01.ani", 0 , -1,0);
		break;
	case 412:
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_4DustTop_Spin.ani", 0 , 0,0);
		break;
	case 414:	
		CQBpsoW2K.sq_SetCurrentAttackInfo(ATK_9_TASERDRIVE4HIT);
		CQBpsoW2K.sq_SetCurrentAttackBonusRate(CQBpsoW2K.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, 2,1.0));
		local CQfdmcFR5 = [
			"4Atk_Atk",
			"4Atk_Beam",
			"4Wind_Wind1",
			"4DustTop_01",
			"4DustTop_02",
			"4Wind_Wind3",
			"4DustTop_03",
			"4Wind_Wind4",
			"4Wind_Wind5"
		];
		foreach(str in CQfdmcFR5)
			sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_" + str + ".ani", 0 , 0,0);
		
		if(CQBpsoW2K.isMyControlObject())	sq_SetMyShake(CQBpsoW2K, 7, 160);
		break;
	case 415:	
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_4DustBottom_01.ani", 0 , -1,0);
		sq_AddDrawOnlyAniFromParent(CQBpsoW2K, CQDxJ73u + "TaserDrive_4Wind_Wind2.ani", 0 , 0,0);
		break;
	}
	return true;
}

function onAttack_TaserDrive(CQMHmH9A, CQna14ZYlQ, CQGeizE, CQhcRWnXB)
{
	if(!CQMHmH9A || CQhcRWnXB)	return false;
	
	local CQpfDDdrwmt = sq_GetCurrentFrameIndex(CQMHmH9A);
	local CQ31v2Pz = CQMHmH9A.getXDistance(CQna14ZYlQ);
	CQMHmH9A.getVar("DemonicLancerDamager").push_obj_vector(CQna14ZYlQ);
	
	switch(CQpfDDdrwmt)
	{
	case 9:
		CQMHmH9A.sq_SetCurrentAttackBonusRate(CQMHmH9A.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, CQ31v2Pz < 230 ? 2:3,1.0));
		break;
	case 14:
		CQMHmH9A.sq_SetCurrentAttackBonusRate(CQMHmH9A.sq_GetBonusRateWithPassive(SKILL_TASERDRIVE, STATE_TASERDRIVE, CQ31v2Pz < 230 ? 2:3,1.0));
		break;
	}
	return true;
}

function onProcCon_TaserDrive(CQMt5zoluC)
{
	if(!CQMt5zoluC) return;
	ForceUse_DemonicLancerMirage(CQMt5zoluC);	
	
}


function po_setCustomData_TaserDrive(CQW9b4Ps, CQ6rVAMQ3DF)
{
	local CQeYWNA5 = CQ6rVAMQ3DF.readDword();			
	local CQXv8hrJXW = CQ6rVAMQ3DF.readDword();		
	local CQxhIq6 = CQ6rVAMQ3DF.readDword();			

	CQW9b4Ps.getVar().push_vector(CQ6rVAMQ3DF.readDword());	
	CQW9b4Ps.getVar().push_vector(CQ6rVAMQ3DF.readDword());	
	CQW9b4Ps.getVar().push_vector(CQ6rVAMQ3DF.readDword());	
	
	local CQP4lIJjD = CQ6rVAMQ3DF.readFloat();			
	CQW9b4Ps.getVar().setFloat(0, CQP4lIJjD);				
	
	if(CQW9b4Ps.isMyControlObject())
	{
		local CQ9ZLVi18ei = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQ9ZLVi18ei);
		sq_IntVectorPush(CQ9ZLVi18ei, CQxhIq6);
		CQW9b4Ps.addSetStatePacket(10 + CQXv8hrJXW, CQ9ZLVi18ei, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TASERDRIVE, po_setCustomData_TaserDrive);


function po_setState_TaserDrive(CQtPQfYF, CQBy3U7nN5, CQvnqaK)
{
	local CQDj3ZmBJ = CQtPQfYF.getTopCharacter();
	if(!CQDj3ZmBJ) 
	{
		if(CQtPQfYF.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQtPQfYF);
		return;
	}
    switch(CQBy3U7nN5)
    {
    case 10:
 		DemonicLancerPassiveObjectSetAlpha(CQtPQfYF, CQvnqaK, CQDj3ZmBJ, ANI_9_TASERDRIVE_BODY + 75);
		
		local CQR5p9RyR3U = sq_GetCustomAttackInfo(CQtPQfYF, 42);
		sq_SetCurrentAttackBonusRate(CQR5p9RyR3U, CQtPQfYF.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQtPQfYF, CQR5p9RyR3U);
		
		for(local CQiXhbVc = 0; CQiXhbVc < CQDj3ZmBJ.getVar("DemonicLancerDamager").get_obj_vector_size(); CQiXhbVc++)
		{
			local CQ1AFoOV4G = CQDj3ZmBJ.getVar("DemonicLancerDamager").get_obj_vector(CQiXhbVc);
			CQ1AFoOV4G = sq_GetCNRDObjectToCollisionObject(CQ1AFoOV4G);
			if(!CQ1AFoOV4G) continue;
			sq_AddHitObject(CQtPQfYF, CQ1AFoOV4G);
			CQDj3ZmBJ.getVar("DemonicLancerDamager").remove_obj_vector(CQ1AFoOV4G);
		}
        break;
    case 11:
		sq_AddDrawOnlyAniFromParent(CQtPQfYF, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQtPQfYF.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQtPQfYF);		
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TASERDRIVE, po_setState_TaserDrive);


function po_onEndCurrentAni_TaserDrive(CQUubKQ)
{
    local CQHUN6hrA = CQUubKQ.getState();
    switch(CQHUN6hrA)
    {
    case 11:
        if(CQUubKQ.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQUubKQ);
        break;
    default:
        if(CQUubKQ.isMyControlObject())
            CQUubKQ.addSetStatePacket(CQHUN6hrA + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TASERDRIVE, po_onEndCurrentAni_TaserDrive);


function po_onKeyFrameFlag_TaserDrive(CQjkycF7TSh, CQE6NutZ)
{
	local CQLVtGzs9W = "character/demoniclancer/effect/animation/taserdrive/";
	switch(CQE6NutZ)
	{
	case 401:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_1_Atk.ani", 0 , 0,0);
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_1_DustTop.ani", 0 , 0,0);
		if(CQjkycF7TSh.isMyControlObject())	sq_SetMyShake(CQjkycF7TSh, 3, 80);
		break;
	case 402:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_1_DustBottom.ani", 0 , -1,0);
		break;
	case 404:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_2_Atk.ani", 0 , 0,0);
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_2_DustTop.ani", 0 , 0,0);
		CQjkycF7TSh.resetHitObjectList();
		if(CQjkycF7TSh.isMyControlObject())	sq_SetMyShake(CQjkycF7TSh, 3, 80);
		break;
	case 405:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_2_DustBottom.ani", 0 , -1,0);
		break;
	case 407:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_3DustBottom_Spin.ani", 0 , -1,0);
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_3DustTop_Spin.ani", 0 , 0,0);
		break;
	case 409:	
		local CQlD944TQ = sq_GetCustomAttackInfo(CQjkycF7TSh, 43);
		sq_SetCurrentAttackBonusRate(CQlD944TQ, CQjkycF7TSh.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQjkycF7TSh, CQlD944TQ);
		local CQIoPzG4G8Q = [
			"3Atk_Atk",
			"3Atk_Beam",
			"3Wind_Wind1",
			"3DustTop_01",
			"3DustTop_02",
			"3Wind_Wind3",
			"3DustTop_03",
			"3Wind_Wind4",
			"3Wind_Wind5"
		];
		foreach(str in CQIoPzG4G8Q)
			sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_" + str + ".ani", 0 , 0,0);
		
		CQjkycF7TSh.sq_PlaySound("DL_QUADRUPLE_DRIVE_02");
		if(CQjkycF7TSh.isMyControlObject())	sq_SetMyShake(CQjkycF7TSh, 7, 160);
		break;
	case 410:	
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_3Wind_Wind2.ani", 0 , 0,0);
		break;
	case 411:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_3DustBottom_01.ani", 0 , -1,0);
		break;
	case 412:
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_4DustTop_Spin.ani", 0 , 0,0);
		break;
	case 414:	
		local CQlD944TQ = sq_GetCustomAttackInfo(CQjkycF7TSh, 44);
		sq_SetCurrentAttackBonusRate(CQlD944TQ, CQjkycF7TSh.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQjkycF7TSh, CQlD944TQ);
		local CQIoPzG4G8Q = [
			"4Atk_Atk",
			"4Atk_Beam",
			"4Wind_Wind1",
			"4DustTop_01",
			"4DustTop_02",
			"4Wind_Wind3",
			"4DustTop_03",
			"4Wind_Wind4",
			"4Wind_Wind5"
		];
		foreach(str in CQIoPzG4G8Q)
			sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_" + str + ".ani", 0 , 0,0);
		
		if(CQjkycF7TSh.isMyControlObject())	sq_SetMyShake(CQjkycF7TSh, 7, 160);
		break;
	case 415:	
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_4DustBottom_01.ani", 0 , -1,0);
		sq_AddDrawOnlyAniFromParent(CQjkycF7TSh, CQLVtGzs9W + "TaserDrive_4Wind_Wind2.ani", 0 , 0,0);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TASERDRIVE,po_onKeyFrameFlag_TaserDrive);


function po_onAttack_TaserDrive(CQCzw2X, CQc9Zka1t, CQANweUoZJT, CQdG5Pfb)
{
	if(!CQCzw2X || CQdG5Pfb)	return false;
	local CQyEENCMSU = CQCzw2X.getCurrentAnimation().GetCurrentFrameIndex();
	local CQNwjhe = CQCzw2X.getXDistance(CQc9Zka1t);
	
	switch(CQyEENCMSU)
	{
	case 9:
		local CQbxHqktp = sq_GetCurrentAttackInfo(CQCzw2X);
		sq_SetCurrentAttackBonusRate(CQbxHqktp, CQCzw2X.getVar().get_vector(CQNwjhe < 230 ? 1:2));
		break;
	case 14:
		local CQbxHqktp = sq_GetCurrentAttackInfo(CQCzw2X);
		sq_SetCurrentAttackBonusRate(CQbxHqktp, CQCzw2X.getVar().get_vector(CQNwjhe < 230 ? 1:2));
		break;
	}
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TASERDRIVE, po_onAttack_TaserDrive);


