
function checkExecutableSkill_Sturm(CQQEFv7xDm)
{
	if (!CQQEFv7xDm) return false;
	local CQPtE7ezE3 = CQQEFv7xDm.sq_IsUseSkill(SKILL_STURM);
	
	if (CQPtE7ezE3)
	{
		CQQEFv7xDm.sq_IntVectClear();
		CQQEFv7xDm.sq_IntVectPush(0);
		CQQEFv7xDm.sq_AddSetStatePacket(STATE_STURM, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Sturm(CQlCbDS67A)
{
	if (!CQlCbDS67A) return false;
	return true;
}

function onSetState_Sturm(CQrSN2rIp, CQCiyTTwNe9, CQcmBe2k, CQATtAFKJ6)
{
	if(!CQrSN2rIp) return;
	local CQd79Nt = CQrSN2rIp.sq_GetVectorData(CQcmBe2k, 0);
	CQrSN2rIp.setSkillSubState(CQd79Nt);
	local CQyVPhzmO = sq_GetSkillLevel(CQrSN2rIp, SKILL_STURM);
	CQrSN2rIp.getVar("MirageSub").setBool(0, true);

	CQrSN2rIp.sq_StopMove();
	switch(CQd79Nt)
	{
	case 0:
		CQrSN2rIp.sq_PlaySound("DL_STURM");
		
		CQrSN2rIp.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_STURM][0]);
		
		local CQNBxQL244V = CQrSN2rIp.sq_GetInputDirection(0) == CQrSN2rIp.getDirection() ? CQrSN2rIp.sq_GetIntData(SKILL_STURM, 0):0;
		CQrSN2rIp.getVar("SturmCount").setInt(0, CQrSN2rIp.sq_GetIntData(SKILL_STURM, 9) + CQNBxQL244V);	
		local CQbGZIpG = CQrSN2rIp.sq_GetIntData(SKILL_STURM, 3);
		CQrSN2rIp.sq_SetStaticMoveInfo(0, CQbGZIpG, CQbGZIpG, true, 300, true);
		CQrSN2rIp.sq_SetMoveDirection(CQrSN2rIp.getDirection(), ENUM_DIRECTION_NEUTRAL);
		
		CQrSN2rIp.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQrSN2rIp.getVar("MirageInfo").clear_vector();
		CQrSN2rIp.getVar("MirageInfo").push_vector(CQrSN2rIp.sq_GetBonusRateWithPassive(SKILL_STURM, STATE_STURM, 0,1.0));	
		CQrSN2rIp.getVar("MirageInfo").push_vector(CQrSN2rIp.getVar("SturmCount").getInt(0));								
		CQrSN2rIp.getVar("MirageInfo").push_vector(CQrSN2rIp.sq_GetIntData(SKILL_STURM, 3));								
		CQrSN2rIp.getVar("MirageInfo").push_vector(CQrSN2rIp.sq_GetIntData(SKILL_STURM, 4));								
		CQrSN2rIp.getVar("MirageInfo").push_vector(CQrSN2rIp.sq_GetIntData(SKILL_STURM, 6));								
		break;
	case 1:
		CQrSN2rIp.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_STURM][1]);
		CQrSN2rIp.sq_SetCurrentAttackInfo(ATK_9_STURM);
		CQrSN2rIp.sq_SetCurrentAttackBonusRate(CQrSN2rIp.sq_GetBonusRateWithPassive(SKILL_STURM, STATE_STURM, 0,1.0));
		
		local CQFEwVbiCG = sq_GetCurrentAttackInfo(CQrSN2rIp);
		sq_SetCurrentAttackeDamageAct(CQFEwVbiCG, 2);
		sq_SetCurrentAttacknUpForce(CQFEwVbiCG, CQrSN2rIp.sq_GetIntData(SKILL_STURM, 4));
		sq_SetCurrentAttacknBackForce(CQFEwVbiCG, CQrSN2rIp.sq_GetIntData(SKILL_STURM, 6));
		
		break;
	case 2:
		CQrSN2rIp.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_STURM][2]);
		sq_CreateDrawOnlyObject(CQrSN2rIp, "character/demoniclancer/effect/animation/sturm/03_finish/sturm_finish_back_spin01.ani", ENUM_DRAWLAYER_NORMAL, true).getCurrentAnimation().setSpeedRate(CQrSN2rIp.getVar("DemonicLancerSpeedRate").getFloat(0));
		break;
	}
	DemonicLancerSetStaticSpeed(CQrSN2rIp);
}

function onEndCurrentAni_Sturm(CQgw5R9)
{
	if(!CQgw5R9) return;
	if(!CQgw5R9.isMyControlObject()) return;
	local CQoxwUZNi = CQgw5R9.getSkillSubState();
	switch(CQoxwUZNi)
	{
	case 2:
		CQgw5R9.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgw5R9.sq_IntVectClear();
		CQgw5R9.sq_IntVectPush(CQoxwUZNi + 1);
		CQgw5R9.sq_AddSetStatePacket(STATE_STURM, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Sturm(CQ2d4aES8DS, CQmME6hY)
{
	if (!CQ2d4aES8DS) return false;
	local CQJHjxM9MW = sq_GetSkillLevel(CQ2d4aES8DS, SKILL_STURM);
	local CQkaHyA = CQ2d4aES8DS.getSkillSubState();
	switch(CQkaHyA)
	{
	case 1:
		if(CQmME6hY == 400)
		{
			local CQaeUFeWs = CQ2d4aES8DS.getVar("DemonicLancerSpeedRate").getFloat(0);
			sq_CreateDrawOnlyObject(CQ2d4aES8DS, "character/demoniclancer/effect/animation/sturm/02_loop/sturm_loop_back_dust01.ani", ENUM_DRAWLAYER_NORMAL, true).getCurrentAnimation().setSpeedRate(CQaeUFeWs);
			sq_AddDrawOnlyAniFromParent(CQ2d4aES8DS, "character/demoniclancer/effect/animation/sturm/02_loop/sturm_sturm_core_spin02.ani", 0 , -1,0).getCurrentAnimation().setSpeedRate(CQaeUFeWs);
			sq_CreateDrawOnlyObject(CQ2d4aES8DS, "character/demoniclancer/effect/animation/sturm/02_loop/sturm_loop_front_blow01.ani", ENUM_DRAWLAYER_NORMAL, true).getCurrentAnimation().setSpeedRate(CQaeUFeWs);
		}
		local CQ5cM3kzgey = CQ2d4aES8DS.getVar("SturmCount").getInt(0);
		if(CQ5cM3kzgey == 0)
		{
			if(CQ2d4aES8DS.isMyControlObject())
			{
				CQ2d4aES8DS.sq_IntVectClear();
				CQ2d4aES8DS.sq_IntVectPush(CQkaHyA + 1);
				CQ2d4aES8DS.sq_AddSetStatePacket(STATE_STURM, STATE_PRIORITY_IGNORE_FORCE, true);
			}
			break;
		}
		CQ2d4aES8DS.resetHitObjectList();
		CQ2d4aES8DS.getVar("SturmCount").setInt(0, CQ5cM3kzgey - 1);
		if(CQ2d4aES8DS.isMyControlObject()) sq_SetMyShake(CQ2d4aES8DS, 1, 80);
		break;
	}
	return true;
}

function onAttack_Sturm(CQwful1X, CQZ1MruIZ6, CQ8JuSc, CQWsf165AJG)
{
	if(!CQwful1X) return;
	CQwful1X.getVar("DemonicLancerDamagers").push_obj_vector(CQZ1MruIZ6);
}

function onProc_Sturm(CQVWAjJK)
{
	if(!CQVWAjJK) return;
	local CQYvcwopom = CQVWAjJK.getSkillSubState();
	if(CQYvcwopom != 0) return;
	
	if(CQVWAjJK.sq_GetInputDirection(0) == CQVWAjJK.getDirection())
	{
		local CQSgCPv = CQVWAjJK.sq_GetIntData(SKILL_STURM, 3)*2;
		CQVWAjJK.sq_SetStaticMoveInfo(0, CQSgCPv, CQSgCPv, true, 300, true);
		CQVWAjJK.sq_SetMoveDirection(CQVWAjJK.getDirection(), ENUM_DIRECTION_NEUTRAL);
	}
}

function onProcCon_Sturm(CQfhrBV2w)
{
	if(!CQfhrBV2w) return;
	
	ForceUse_DemonicLancerMirage(CQfhrBV2w);	
}



function po_setCustomData_Sturm(CQu47gIFHbo, CQMZemqn)
{
	local CQnP6sgRId = CQMZemqn.readDword();			
	local CQGysCB = CQMZemqn.readDword();		
	local CQhnTdOyb = CQMZemqn.readDword();			
	
	CQu47gIFHbo.getVar().push_vector(CQMZemqn.readDword());	
	CQu47gIFHbo.getVar().push_vector(CQMZemqn.readDword());	
	CQu47gIFHbo.getVar().push_vector(CQMZemqn.readDword());	
	CQu47gIFHbo.getVar().push_vector(CQMZemqn.readDword());	
	CQu47gIFHbo.getVar().push_vector(CQMZemqn.readDword());	
	
	local CQpjJnlYX8U = CQMZemqn.readFloat();			
	CQu47gIFHbo.getVar().setFloat(0, CQpjJnlYX8U);				
	if(CQu47gIFHbo.isMyControlObject())
	{
		local CQ35mE3B = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQ35mE3B);
		sq_IntVectorPush(CQ35mE3B, CQhnTdOyb);
		CQu47gIFHbo.addSetStatePacket(10 + CQGysCB, CQ35mE3B, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_STURM, po_setCustomData_Sturm);


function po_setState_Sturm(CQqX2LGPSL, CQKAm8y, CQTu2Yx8q)
{
	local CQsmii5ZNJh = CQqX2LGPSL.getTopCharacter();
	if(!CQsmii5ZNJh) 
	{
		if(CQqX2LGPSL.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQqX2LGPSL);
		return;
	}
    switch(CQKAm8y)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQqX2LGPSL, CQTu2Yx8q, CQsmii5ZNJh, ANI_9_STURM_READY_BODY + 75);
		
        break;
    case 11:
		DemonicLancerPassiveObjectSetAlpha(CQqX2LGPSL, CQTu2Yx8q, CQsmii5ZNJh, ANI_9_STURM_LOOP_BODY + 75);
		CQqX2LGPSL.getVar().set_vector(1, CQsmii5ZNJh.getVar("SturmCount").getInt(0));
		
		local CQ6TRJEs = sq_GetCustomAttackInfo(CQqX2LGPSL, 30);
		sq_SetCurrentAttackBonusRate(CQ6TRJEs, CQqX2LGPSL.getVar().get_vector(0));
		sq_SetCurrentAttackeDamageAct(CQ6TRJEs, 2);
		sq_SetCurrentAttacknUpForce(CQ6TRJEs, CQqX2LGPSL.getVar().get_vector(3));
		sq_SetCurrentAttacknBackForce(CQ6TRJEs, CQqX2LGPSL.getVar().get_vector(4));
		sq_SetCurrentAttackInfo(CQqX2LGPSL, CQ6TRJEs);
		
		for(local CQw7D5nla = 0; CQw7D5nla < CQsmii5ZNJh.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQw7D5nla++)
		{
			local CQZVvxd5RGX = CQsmii5ZNJh.getVar("DemonicLancerDamagers").get_obj_vector(CQw7D5nla);
			CQZVvxd5RGX = sq_GetCNRDObjectToCollisionObject(CQZVvxd5RGX);
			if(!CQZVvxd5RGX) continue;
			sq_AddHitObject(CQqX2LGPSL, CQZVvxd5RGX);
			CQsmii5ZNJh.getVar("DemonicLancerDamagers").remove_obj_vector(CQZVvxd5RGX);
		}
        break;
    case 12:
		DemonicLancerPassiveObjectSetAlpha(CQqX2LGPSL, CQTu2Yx8q, CQsmii5ZNJh, ANI_9_STURM_FINISH_BODY + 75);
		sq_CreateDrawOnlyObject(CQqX2LGPSL, "character/demoniclancer/effect/animation/sturm/03_finish/sturm_finish_back_spin01.ani", ENUM_DRAWLAYER_NORMAL, true).getCurrentAnimation().setSpeedRate(CQqX2LGPSL.getVar().getFloat(0));
		sq_AddDrawOnlyAniFromParent(CQqX2LGPSL, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_STURM, po_setState_Sturm);


function po_onEndCurrentAni_Sturm(CQ8DByXJ)
{
    local CQWoWFa = CQ8DByXJ.getState();
    switch(CQWoWFa)
    {
    case 12:
        if(CQ8DByXJ.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQ8DByXJ);
        break;
    default:
        if(CQ8DByXJ.isMyControlObject())
            CQ8DByXJ.addSetStatePacket(CQWoWFa + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_STURM, po_onEndCurrentAni_Sturm);


function po_onKeyFrameFlag_Sturm(CQVpV3Ujn, CQYQWl11Add)
{
	local CQSz8rSo = CQVpV3Ujn.getState();
	switch(CQSz8rSo)
	{
	case 11:
		if(CQYQWl11Add == 400)
		{
			local CQf9OSrniP = CQVpV3Ujn.getVar().getFloat(0);
			sq_CreateDrawOnlyObject(CQVpV3Ujn, "character/demoniclancer/effect/animation/sturm/02_loop/sturm_loop_back_dust01.ani", ENUM_DRAWLAYER_NORMAL, true).getCurrentAnimation().setSpeedRate(CQf9OSrniP);
			sq_AddDrawOnlyAniFromParent(CQVpV3Ujn, "character/demoniclancer/effect/animation/sturm/02_loop/sturm_sturm_core_spin02.ani", 0 , -1,0).getCurrentAnimation().setSpeedRate(CQf9OSrniP);
			sq_CreateDrawOnlyObject(CQVpV3Ujn, "character/demoniclancer/effect/animation/sturm/02_loop/sturm_loop_front_blow01.ani", ENUM_DRAWLAYER_NORMAL, true).getCurrentAnimation().setSpeedRate(CQf9OSrniP);
		}
		local CQuNlMT = CQVpV3Ujn.getVar().get_vector(1);
		if(CQuNlMT == 0)
		{
			if(CQVpV3Ujn.isMyControlObject())
			{
				local CQMGLj2DQ = sq_GetGlobalIntVector();
				sq_IntVectorClear(CQMGLj2DQ);
				sq_IntVectorPush(CQMGLj2DQ, 0);
				CQVpV3Ujn.addSetStatePacket(12, CQMGLj2DQ, STATE_PRIORITY_AUTO, false, "");
			}
			break;
		}
		CQVpV3Ujn.resetHitObjectList();
		CQVpV3Ujn.getVar().set_vector(1, CQuNlMT - 1);
		if(CQVpV3Ujn.isMyControlObject()) sq_SetMyShake(CQVpV3Ujn, 1, 80);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_STURM,po_onKeyFrameFlag_Sturm);
