

function checkExecutableSkill_TwinPunto(CQp9yCTnX)
{
	if (!CQp9yCTnX) return false;
	local CQ3NNf2Rmvb = CQp9yCTnX.sq_IsUseSkill(SKILL_TWINPUNTO);
	
	if (CQ3NNf2Rmvb)
	{
		CQp9yCTnX.sq_IntVectClear();
		CQp9yCTnX.sq_IntVectPush(0);
		CQp9yCTnX.sq_AddSetStatePacket(STATE_TWINPUNTO, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TwinPunto(CQqGyUDD)
{
	if (!CQqGyUDD) return false;
	return true;
}

function onSetState_TwinPunto(CQKa9EWyzB, CQTePZl, CQscx93VN, CQ6fXvoPeCR)
{
	if(!CQKa9EWyzB) return;
	local CQe1wovr = CQKa9EWyzB.sq_GetVectorData(CQscx93VN, 0);
	CQKa9EWyzB.setSkillSubState(CQe1wovr);
	local CQXJZK87Rs = sq_GetSkillLevel(CQKa9EWyzB, SKILL_TWINPUNTO);
	CQKa9EWyzB.getVar("MirageSub").setBool(0, true);
	
	CQKa9EWyzB.sq_StopMove();
	switch(CQe1wovr)
	{
	case 0:
		CQKa9EWyzB.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_TWINPUNTO][0]);
		CQKa9EWyzB.sq_SetCurrentAttackInfo(ATK_9_TWINPUNTO_1);
		CQKa9EWyzB.sq_SetCurrentAttackBonusRate(CQKa9EWyzB.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, 0,1.0));
		
		CQKa9EWyzB.getVar("MirageInfo").clear_vector();
		CQKa9EWyzB.getVar("MirageInfo").push_vector(CQKa9EWyzB.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, 0,1.0));
		CQKa9EWyzB.getVar("MirageInfo").push_vector(CQKa9EWyzB.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, 1,1.0));
		CQKa9EWyzB.getVar("MirageInfo").push_vector(CQKa9EWyzB.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, 2,1.0));
		CQKa9EWyzB.getVar("MirageInfo").push_vector(CQKa9EWyzB.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, 3,1.0));
		CQKa9EWyzB.getVar("MirageInfo").push_vector(1);
		
		break;
	case 1:
		CQKa9EWyzB.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_TWINPUNTO][1]);
		CQKa9EWyzB.sq_SetCurrentAttackInfo(ATK_9_TWINPUNTO_2);
		CQKa9EWyzB.sq_SetCurrentAttackBonusRate(CQKa9EWyzB.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, 2,1.0));
		CQKa9EWyzB.sq_PlaySound("DL_TWINPUNTO");
		
		break;
	}
	DemonicLancerSetStaticSpeed(CQKa9EWyzB);
	CQKa9EWyzB.getVar("TwinPuntoDamager").clear_obj_vector();
}

function onAttack_TwinPunto(CQxsw6Z, CQPr5cEs4, CQ9YaynlnEM, CQtRjGN4)
{
	if(!CQxsw6Z || CQtRjGN4)	return false;
	local CQBgH4PJTn = CQxsw6Z.getSkillSubState();
	local CQR3Ulw = CQxsw6Z.getXDistance(CQPr5cEs4);
	CQxsw6Z.getVar("TwinPuntoDamager").push_obj_vector(CQPr5cEs4);
	CQxsw6Z.sq_SetCurrentAttackBonusRate(CQxsw6Z.sq_GetBonusRateWithPassive(SKILL_TWINPUNTO, STATE_TWINPUNTO, CQR3Ulw < 100 ? (0 + CQBgH4PJTn*2):(1 + CQBgH4PJTn*2),1.0));
	return true;
}

function onEndCurrentAni_TwinPunto(CQiL1Wjh9Mj)
{
	if(!CQiL1Wjh9Mj) return;
	if(!CQiL1Wjh9Mj.isMyControlObject()) return;
	local CQ1OUDMH = CQiL1Wjh9Mj.getSkillSubState();
	switch(CQ1OUDMH)
	{
	case 1:
		CQiL1Wjh9Mj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQiL1Wjh9Mj.sq_IntVectClear();
		CQiL1Wjh9Mj.sq_IntVectPush(CQ1OUDMH + 1);
		CQiL1Wjh9Mj.sq_AddSetStatePacket(STATE_TWINPUNTO, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_TwinPunto(CQUyM1AoMA, CQHnukc)
{
	if (!CQUyM1AoMA) return false;
	local CQjjfe6Ms = sq_GetSkillLevel(CQUyM1AoMA, SKILL_TWINPUNTO);
	switch(CQHnukc)
	{
	case 0:
		local CQE5SPJDgO3 = sq_GetCurrentFrameIndex(CQUyM1AoMA);
		if(CQE5SPJDgO3 == 2)
		{
			CQUyM1AoMA.sq_PlaySound("QUICKPUNTO_STAB");
			if(sq_GetSkillLevel(CQUyM1AoMA, SKILL_FORMLESSSPEARMAN) > 0)
			{
				local CQ4XYNit = (CQUyM1AoMA.getVar("MirageInfo").get_vector(0)*CQUyM1AoMA.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 0, sq_GetSkillLevel(CQUyM1AoMA, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				local CQQACgYd5z = (CQUyM1AoMA.getVar("MirageInfo").get_vector(1)*CQUyM1AoMA.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 1, sq_GetSkillLevel(CQUyM1AoMA, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				local CQLurq7 = (CQUyM1AoMA.getVar("MirageInfo").get_vector(2)*CQUyM1AoMA.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 2, sq_GetSkillLevel(CQUyM1AoMA, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				local CQlUCIsPS = (CQUyM1AoMA.getVar("MirageInfo").get_vector(3)*CQUyM1AoMA.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 3, sq_GetSkillLevel(CQUyM1AoMA, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				
				CQUyM1AoMA.sq_StartWrite();
				CQUyM1AoMA.sq_WriteDword(SKILL_TWINPUNTO);
				CQUyM1AoMA.sq_WriteDword(0);
				CQUyM1AoMA.sq_WriteDword(0);
				CQUyM1AoMA.sq_WriteDword(0);
				CQUyM1AoMA.sq_WriteDword(CQ4XYNit);		
				CQUyM1AoMA.sq_WriteDword(CQQACgYd5z);		
				CQUyM1AoMA.sq_WriteDword(CQLurq7);		
				CQUyM1AoMA.sq_WriteDword(CQlUCIsPS);		
				CQUyM1AoMA.sq_WriteDword(1);			
				CQUyM1AoMA.sq_WriteFloat(CQUyM1AoMA.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
				CQUyM1AoMA.sq_SendCreatePassiveObjectPacket(24384, 0, 30, -1, 0); 
			}
		}
		if(CQUyM1AoMA.isMyControlObject()) sq_SetMyShake(CQUyM1AoMA, 4, 80);
		return true;
	case 401:
		CQUyM1AoMA.sq_PlaySound("QUICKPUNTO_STAB");
		if(CQUyM1AoMA.isMyControlObject()) sq_SetMyShake(CQUyM1AoMA, 4, 80);
		return true;
	}
	return true;
}

function onProcCon_TwinPunto(CQIkrCmxlTK)
{
	if(!CQIkrCmxlTK) return;
	ForceUse_DemonicLancerMirage(CQIkrCmxlTK);	
	
	if(sq_GetSkillLevel(CQIkrCmxlTK, SKILL_FORMLESSSPEARMAN) > 0)
	{
		ForceUse_DemonicLancer(CQIkrCmxlTK, SKILL_TASERDRIVE, [], STATE_TASERDRIVE);		
	}
}


function po_setCustomData_TwinPunto(CQ766fR7, CQrCsUVZN2)
{
	local CQCSTEO = CQrCsUVZN2.readDword();			
	local CQciKZQTH = CQrCsUVZN2.readDword();		
	local CQAmq83LfMa = CQrCsUVZN2.readDword();			

	CQ766fR7.getVar().push_vector(CQrCsUVZN2.readDword());	
	CQ766fR7.getVar().push_vector(CQrCsUVZN2.readDword());	
	CQ766fR7.getVar().push_vector(CQrCsUVZN2.readDword());	
	CQ766fR7.getVar().push_vector(CQrCsUVZN2.readDword());	
	CQ766fR7.getVar().push_vector(CQrCsUVZN2.readDword());	
	
	local CQdQ2tFE = CQrCsUVZN2.readFloat();			
	CQ766fR7.getVar().setFloat(0, CQdQ2tFE);				
	print(CQdQ2tFE)
    if(CQ766fR7.isMyControlObject())
	{
		local CQyzmFtm3A = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQyzmFtm3A);
		sq_IntVectorPush(CQyzmFtm3A, CQAmq83LfMa);
		CQ766fR7.addSetStatePacket(10 + CQciKZQTH, CQyzmFtm3A, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TWINPUNTO, po_setCustomData_TwinPunto);


function po_setState_TwinPunto(CQymFzjsAJ, CQodrZf1DAO, CQZ7ZlIn2F)
{
	local CQdRCR6bZU = CQymFzjsAJ.getTopCharacter();
	if(!CQdRCR6bZU) 
	{
		if(CQymFzjsAJ.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQymFzjsAJ);
		return;
	}
	
    switch(CQodrZf1DAO)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQymFzjsAJ, CQZ7ZlIn2F, CQdRCR6bZU, ANI_9_TWINPUNTO_1 + 75);
		
		local CQOywLYRY7 = sq_GetCustomAttackInfo(CQymFzjsAJ, 51);
		sq_SetCurrentAttackBonusRate(CQOywLYRY7, CQymFzjsAJ.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQymFzjsAJ, CQOywLYRY7);
        break;
    case 11:
		DemonicLancerPassiveObjectSetAlpha(CQymFzjsAJ, CQZ7ZlIn2F, CQdRCR6bZU, ANI_9_TWINPUNTO_2 + 75);
        
		local CQOywLYRY7 = sq_GetCustomAttackInfo(CQymFzjsAJ, 53);
		sq_SetCurrentAttackBonusRate(CQOywLYRY7, CQymFzjsAJ.getVar().get_vector(2));
		sq_SetCurrentAttackInfo(CQymFzjsAJ, CQOywLYRY7);
        break;
    case 12:
		if(CQymFzjsAJ.getVar().get_vector(4) == 0)
			sq_AddDrawOnlyAniFromParent(CQymFzjsAJ, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQymFzjsAJ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQymFzjsAJ);
        break;
    }
	if(CQymFzjsAJ.getVar().get_vector(4) == 1) return;
	
	for(local CQWjaYLyh = 0; CQWjaYLyh < CQdRCR6bZU.getVar("TwinPuntoDamager").get_obj_vector_size(); CQWjaYLyh++)
	{
		local CQV5kuqYykM = CQdRCR6bZU.getVar("TwinPuntoDamager").get_obj_vector(CQWjaYLyh);
		CQV5kuqYykM = sq_GetCNRDObjectToCollisionObject(CQV5kuqYykM);
		if(!CQV5kuqYykM) continue;
		sq_AddHitObject(CQymFzjsAJ, CQV5kuqYykM);
		CQdRCR6bZU.getVar("TwinPuntoDamager").remove_obj_vector(CQV5kuqYykM);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TWINPUNTO, po_setState_TwinPunto);


function po_onEndCurrentAni_TwinPunto(CQYXHHgB)
{
    local CQSAU5BPmH = CQYXHHgB.getState();
    switch(CQSAU5BPmH)
    {
    case 12:
        if(CQYXHHgB.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQYXHHgB);
        break;
    default:
        if(CQYXHHgB.isMyControlObject())
            CQYXHHgB.addSetStatePacket(CQSAU5BPmH + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TWINPUNTO, po_onEndCurrentAni_TwinPunto);


function po_onKeyFrameFlag_TwinPunto(CQfu1zO, CQuUUtQ8z)
{
	switch(CQuUUtQ8z)
	{
	case 0:
		local CQMk1FhZEFF = CQfu1zO.getCurrentAnimation();
		local CQn7u2Fe = CQMk1FhZEFF.GetCurrentFrameIndex();
		if(CQn7u2Fe == 2) CQfu1zO.sq_PlaySound("QUICKPUNTO_STAB");
		if(CQfu1zO.isMyControlObject()) sq_SetMyShake(CQfu1zO, 4, 80);
		return true;
	case 401:
		CQfu1zO.sq_PlaySound("QUICKPUNTO_STAB");
		if(CQfu1zO.isMyControlObject()) sq_SetMyShake(CQfu1zO, 4, 80);
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_TWINPUNTO,po_onKeyFrameFlag_TwinPunto);


function po_onAttack_TwinPunto(CQGVfTtley, CQhDSrx, CQpFYA5av, CQ3pVMHqOri)
{
	local CQqQrhuh = CQGVfTtley.getState();
	local CQKzCQdHul = CQGVfTtley.getXDistance(CQhDSrx);
    switch(CQqQrhuh)
    {
    case 10:
		local CQT9rOX = sq_GetCurrentAttackInfo(CQGVfTtley);
		sq_SetCurrentAttackBonusRate(CQT9rOX, CQGVfTtley.getVar().get_vector(CQKzCQdHul < 100 ? 0:1));
		
        break;
    case 11:
		local CQT9rOX = sq_GetCurrentAttackInfo(CQGVfTtley);
		sq_SetCurrentAttackBonusRate(CQT9rOX, CQGVfTtley.getVar().get_vector(CQKzCQdHul < 100 ? 2:3));
		
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_TWINPUNTO, po_onAttack_TwinPunto);
