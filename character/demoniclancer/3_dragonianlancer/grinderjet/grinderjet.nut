
function checkExecutableSkill_GrinderJet(CQVeZL39FI)
{
	if (!CQVeZL39FI) return false;
	local CQYcw8F = CQVeZL39FI.sq_IsUseSkill(SKILL_GRINDERJET);
	
	if (CQYcw8F)
	{
		CQVeZL39FI.sq_AddSetStatePacket(STATE_GRINDERJET, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_GrinderJet(CQSfLYtra)
{
	if (!CQSfLYtra) return false;
	return true;
}

function onSetState_GrinderJet(CQf1Qixz1a6, CQu24H5X, CQMKE5HILU, CQnIjxn)
{
	if(!CQf1Qixz1a6) return;
	local CQGtGtd5A = sq_GetSkillLevel(CQf1Qixz1a6, SKILL_GRINDERJET);
	
	increase_ServerntLanceCount(CQf1Qixz1a6, false, 5);	
	
	CQf1Qixz1a6.sq_StopMove();
	CQf1Qixz1a6.sq_SetCurrentAnimation(ANI_9_GRINDERJET_BODY);
	CQf1Qixz1a6.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_GrinderJet(CQhbnFXK6bZ)
{
	if(!CQhbnFXK6bZ) return;
	if(!CQhbnFXK6bZ.isMyControlObject()) return;
	CQhbnFXK6bZ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onTimeEvent_GrinderJet(CQphG3ap, CQ34nTUjVd, CQqZNrf)
{
	if(!CQphG3ap) return false;
	switch(CQ34nTUjVd)
	{
	case 0:
		local CQKPySAoG = "character/demoniclancer/effect/animation/grinderjet/boomspearout_0" + CQqZNrf.tostring() + ".ani";
		sq_AddDrawOnlyAniFromParent(CQphG3ap, CQKPySAoG, 0 ,0 ,0);
		if(CQqZNrf < 5)
			sq_AddDrawOnlyAniFromParent(CQphG3ap, "character/demoniclancer/effect/animation/grinderjet/hit0" + CQqZNrf.tostring() + "_00.ani", 0 , 1,0);
		
		sq_AddDrawOnlyAniFromParent(CQphG3ap, "character/demoniclancer/effect/animation/grinderjet/sparkfront0" + CQqZNrf.tostring() + "_00.ani", 0 , 1,0);
		sq_AddDrawOnlyAniFromParent(CQphG3ap, "character/demoniclancer/effect/animation/grinderjet/sparkmiddle0" + CQqZNrf.tostring() + "_00.ani", 0 , 1,0);
		sq_AddDrawOnlyAniFromParent(CQphG3ap, "character/demoniclancer/effect/animation/grinderjet/startspearin0" + CQqZNrf.tostring() + "_00.ani", 0 , 1,0);
		break;
	}
	return false;
}

function onKeyFrameFlag_GrinderJet(CQTydMrnd7I, CQsnAjTR)
{
	if (!CQTydMrnd7I) return false;
	local CQ6jcQ2F2I = sq_GetSkillLevel(CQTydMrnd7I, SKILL_GRINDERJET);
	switch(CQsnAjTR)
	{
	case 401:	
		local CQx5XODyv = CQTydMrnd7I.getCurrentAnimation();
		local CQPXxBWYZqV = CQx5XODyv.getDelaySum(1, 10);
		local CQ9AXR7B = CQPXxBWYZqV/5;
		CQTydMrnd7I.setTimeEvent(0, CQ9AXR7B, 5, false);
		
		if(CQTydMrnd7I.isMyControlObject())
		{
			local CQtuemKPu3 = CQTydMrnd7I.sq_GetIntData(SKILL_GRINDERJET, 0);	
			local CQBU6so = CQTydMrnd7I.sq_GetSkillLoad(SKILL_SERVERNTLANCE);
			if(CQBU6so)
				CQtuemKPu3 += CQBU6so.getRemainLoadNumber()*10;	
			CQTydMrnd7I.sq_StartWrite();
			CQTydMrnd7I.sq_WriteDword(SKILL_GRINDERJET);
			CQTydMrnd7I.sq_WriteDword(CQTydMrnd7I.sq_GetBonusRateWithPassive(SKILL_GRINDERJET, STATE_GRINDERJET, 0,1.0));
			CQTydMrnd7I.sq_WriteDword(CQTydMrnd7I.sq_GetBonusRateWithPassive(SKILL_GRINDERJET, STATE_GRINDERJET, 1,1.0));
			CQTydMrnd7I.sq_WriteDword(CQTydMrnd7I.sq_GetBonusRateWithPassive(SKILL_GRINDERJET, STATE_GRINDERJET, 2,1.0));
			CQTydMrnd7I.sq_WriteDword(CQtuemKPu3);		
			CQTydMrnd7I.sq_WriteDword(CQTydMrnd7I.sq_GetIntData(SKILL_GRINDERJET, 2));	
			CQTydMrnd7I.sq_WriteDword(CQTydMrnd7I.sq_GetIntData(SKILL_GRINDERJET, 8));	
			CQTydMrnd7I.sq_SendCreatePassiveObjectPacket(24384, 0, 44, 0, 106);
		}
		break;
	case 408:
		if(CQTydMrnd7I.isMyControlObject())	sq_SetMyShake(CQTydMrnd7I, 7, 200);
		break;
	case 411:	
		onChangePassiveObjectState_DemonicLancer(CQTydMrnd7I, 24384, SKILL_GRINDERJET, -1, 11);
		break;	
	case 419:	
		
		break;
	}
	return true;
}


function po_setCustomData_GrinderJet(CQvqaXv8m, CQDlkd9ZD1A)
{
	local CQR8JnZs = sq_GetCustomAttackInfo(CQvqaXv8m, 94);	
    sq_SetCurrentAttackBonusRate(CQR8JnZs, CQDlkd9ZD1A.readDword());
	sq_SetCurrentAttackInfo(CQvqaXv8m, CQR8JnZs);
    CQvqaXv8m.getVar().push_vector(CQDlkd9ZD1A.readDword());					
	local CQR8JnZs = sq_GetCustomAttackInfo(CQvqaXv8m, 95);	
    sq_SetCurrentAttackBonusRate(CQR8JnZs, CQDlkd9ZD1A.readDword());
    CQvqaXv8m.getVar().push_vector(CQDlkd9ZD1A.readDword());					
	CQvqaXv8m.getVar().push_vector(CQvqaXv8m.getXPos());							
	CQvqaXv8m.getVar().push_vector(sq_GetDistancePos(CQvqaXv8m.getXPos(), CQvqaXv8m.getDirection(), CQDlkd9ZD1A.readDword()));	
	
	CQvqaXv8m.setTimeEvent(0, CQDlkd9ZD1A.readDword(), 0, false);
    if(CQvqaXv8m.isMyControlObject())
        CQvqaXv8m.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GRINDERJET, po_setCustomData_GrinderJet);


function po_setState_GrinderJet(CQ1FJLh, CQUpU7Nar, CQHQ1YPqKPt)
{
    switch(CQUpU7Nar)
    {
    case 10:	
		local CQjziiwj = CQ1FJLh.getCustomAnimation(132);
        local CQE9RHjHPe = CQ1FJLh.getVar().get_vector(1) / 100.0;
        CQjziiwj.setImageRateFromOriginal(CQE9RHjHPe, CQE9RHjHPe);
        CQjziiwj.setAutoLayerWorkAnimationAddSizeRate(CQE9RHjHPe);
        sq_SetAttackBoundingBoxSizeRate(CQjziiwj, CQE9RHjHPe, CQE9RHjHPe, CQE9RHjHPe);
        CQ1FJLh.setCurrentAnimation(CQjziiwj);
		
		local CQ4NS5G = sq_AddDrawOnlyAniFromParent(CQ1FJLh, "character/demoniclancer/effect/animation/grinderjet/jetspark_00.ani", 0 , 1, -CQ1FJLh.getZPos());
		sq_moveWithParent(CQ1FJLh, CQ4NS5G);
		destroyObjectByVar(CQ1FJLh, "effect");
		CQ1FJLh.getVar("effect").push_obj_vector(CQ4NS5G);
		if(CQ1FJLh.isMyControlObject())	sq_SetMyShake(CQ1FJLh, 3, 1000);
        break;
    case 11:	
		local CQjziiwj = CQ1FJLh.getCustomAnimation(132);
        local CQE9RHjHPe = CQ1FJLh.getVar().get_vector(1) / 100.0;
        CQjziiwj.setImageRateFromOriginal(CQE9RHjHPe, CQE9RHjHPe);
        CQjziiwj.setAutoLayerWorkAnimationAddSizeRate(CQE9RHjHPe);
        sq_SetAttackBoundingBoxSizeRate(CQjziiwj, CQE9RHjHPe, CQE9RHjHPe, CQE9RHjHPe);
        CQ1FJLh.setCurrentAnimation(CQjziiwj);
		CQ1FJLh.getVar("Time").push_vector(sq_GetObjectTime(CQ1FJLh));
		
        local CQlwYF6D = sq_GetCustomAttackInfo(CQ1FJLh, 94);
        sq_SetCurrentAttackPower(CQlwYF6D, CQ1FJLh.getVar().get_vector(0));
        sq_SetCurrentAttackInfo(CQ1FJLh, CQlwYF6D);
		
		sq_AddDrawOnlyAniFromParent(CQ1FJLh, "character/demoniclancer/effect/animation/grinderjet/sparkmiddle01_00.ani", 0 , 1, -CQ1FJLh.getZPos());
		sq_AddDrawOnlyAniFromParent(CQ1FJLh, "character/demoniclancer/effect/animation/grinderjet/sparkmiddle06_00.ani", 0 , 1, -CQ1FJLh.getZPos());
		if(CQ1FJLh.isMyControlObject())	sq_SetMyShake(CQ1FJLh, 3, 1000);
        break;
    case 12:	
		destroyObjectByVar(CQ1FJLh, "effect");
		sq_SetCurrentAttackInfoFromCustomIndex(CQ1FJLh, 95);
		CQ1FJLh.stopTimeEvent(0);
        local CQjziiwj = CQ1FJLh.getCustomAnimation(133);
        local CQE9RHjHPe = CQ1FJLh.getVar().get_vector(1) / 100.0;
        CQjziiwj.setImageRateFromOriginal(CQE9RHjHPe, CQE9RHjHPe);
        CQjziiwj.setAutoLayerWorkAnimationAddSizeRate(CQE9RHjHPe);
        sq_SetAttackBoundingBoxSizeRate(CQjziiwj, CQE9RHjHPe, CQE9RHjHPe, CQE9RHjHPe);
        CQ1FJLh.setCurrentAnimation(CQjziiwj);
		
		sq_AddDrawOnlyAniFromParent(CQ1FJLh, "character/demoniclancer/effect/animation/grinderjet/sparkfront06_00.ani", 0 , 1, -CQ1FJLh.getZPos());
		if(CQ1FJLh.isMyControlObject())	sq_SetMyShake(CQ1FJLh, 10, 500);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GRINDERJET, po_setState_GrinderJet);


function po_onTimeEvent_GrinderJet(CQc17rfVaFi, CQPJIAC, CQ9slMscY)
{
    CQc17rfVaFi.resetHitObjectList();
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GRINDERJET, po_onTimeEvent_GrinderJet);


function po_onEndCurrentAni_GrinderJet(CQtILjm7LSl)
{
    local CQBWqQRZ = CQtILjm7LSl.getState();
    switch(CQBWqQRZ)
    {
    case 12:
        if(CQtILjm7LSl.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQtILjm7LSl);
        break;
    default:
        if(CQtILjm7LSl.isMyControlObject())
            CQtILjm7LSl.addSetStatePacket(CQBWqQRZ + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GRINDERJET, po_onEndCurrentAni_GrinderJet);


function po_procAppend_GrinderJet(CQ6ZfV5I)
{
    local CQpawr16BUI = CQ6ZfV5I.getState();
    switch(CQpawr16BUI)
    {
    case 11:
        local CQR33RlLm = CQ6ZfV5I.getVar().get_vector(2);
        local CQiLpm3aVw6 = CQ6ZfV5I.getVar().get_vector(3);
		local CQ1OgaFm = sq_GetObjectTime(CQ6ZfV5I) - CQ6ZfV5I.getVar("Time").get_vector(0);
		local CQUtFXt3p5 = 100;
		if(CQ1OgaFm <= CQUtFXt3p5)
			sq_setCurrentAxisPos(CQ6ZfV5I, 0, sq_GetUniformVelocity(CQR33RlLm, CQiLpm3aVw6, CQ1OgaFm, CQUtFXt3p5));
		else
		{
			if(CQ6ZfV5I.isMyControlObject())	
				CQ6ZfV5I.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		}
        break;
    case 10:
		local CQHbbdz = CQ6ZfV5I.getParent();
		CQHbbdz = sq_GetCNRDObjectToSQRCharacter(CQHbbdz);
		if(!CQHbbdz)
		{
			if(CQ6ZfV5I.isMyControlObject())	
				sq_SendDestroyPacketPassiveObject(CQ6ZfV5I);
			return;
		}
		if(CQHbbdz.getState() != STATE_GRINDERJET && CQ6ZfV5I.isMyControlObject())
			CQ6ZfV5I.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GRINDERJET, po_procAppend_GrinderJet);


function po_onAttack_GrinderJet(CQjhNb4ie, CQE4vppgJ3Z, CQ4XBLbM, CQQAt79DOF)
{
	local CQLu9YX = CQjhNb4ie.getState();
    switch(CQLu9YX)
    {
    case 10:
    case 11:
		if(!CQE4vppgJ3Z.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQjhNb4ie,CQE4vppgJ3Z) && !sq_IsFixture(CQE4vppgJ3Z))
		{
			local CQlUPuadu = CNSquirrelAppendage.sq_AppendAppendage(CQE4vppgJ3Z, CQjhNb4ie, SKILL_GRINDERJET, false, "character/demoniclancer/3_dragonianlancer/grinderjet/ap_grinderjet.nut", true);				 
			if(CQlUPuadu) 
			{
				sq_MoveToAppendageForce(CQE4vppgJ3Z, CQjhNb4ie, CQjhNb4ie, 90, -1, CQE4vppgJ3Z.getZPos() - 100, 200, true, CQlUPuadu);
				CQlUPuadu.getAppendageInfo().setValidTime(250);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_GRINDERJET, po_onAttack_GrinderJet);


