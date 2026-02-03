
function checkExecutableSkill_MesoCyclone(CQMwIjq)
{
	if (!CQMwIjq) return false;
	local CQnx7w2tu = CQMwIjq.sq_IsUseSkill(SKILL_MESOCYCLONE);
	
	if (CQnx7w2tu)
	{
		CQMwIjq.sq_IntVectClear();
		CQMwIjq.sq_IntVectPush(0);
		CQMwIjq.sq_AddSetStatePacket(STATE_MESOCYCLONE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_MesoCyclone(CQGdIODxCSL)
{
	if (!CQGdIODxCSL) return false;
	return true;
}

function onSetState_MesoCyclone(CQhMlBW7, CQpHLglODc, CQ3sqm4, CQTr3sGTQ78)
{
	if(!CQhMlBW7) return;
	local CQaYpXb = CQhMlBW7.sq_GetVectorData(CQ3sqm4, 0);
	CQhMlBW7.setSkillSubState(CQaYpXb);
	local CQ5R3d9Ec = sq_GetSkillLevel(CQhMlBW7, SKILL_MESOCYCLONE);
	CQhMlBW7.getVar("MirageSub").setBool(0, true);

	CQhMlBW7.sq_StopMove();
	switch(CQaYpXb)
	{
	case 0:
		CQhMlBW7.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MESOCYCLONE][0]);
		CQhMlBW7.getVar("MesoCycloneCount").setInt(0, CQhMlBW7.sq_GetIntData(SKILL_MESOCYCLONE, 0));	
		
		CQhMlBW7.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQhMlBW7.getVar("MirageInfo").clear_vector();
		CQhMlBW7.getVar("MirageInfo").push_vector(CQhMlBW7.sq_GetBonusRateWithPassive(SKILL_MESOCYCLONE, STATE_MESOCYCLONE, 0,1.0));
		CQhMlBW7.getVar("MirageInfo").push_vector(CQhMlBW7.getVar("MesoCycloneCount").getInt(0));
		
		if(CQhMlBW7.isMyControlObject())	sq_SetMyShake(CQhMlBW7, 1, 80);
		break;
	case 1:
		CQhMlBW7.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MESOCYCLONE][1]);
		CQhMlBW7.sq_SetCurrentAttackInfo(ATK_9_MESOCYCLONE);
		CQhMlBW7.sq_SetCurrentAttackBonusRate(CQhMlBW7.sq_GetBonusRateWithPassive(SKILL_MESOCYCLONE, STATE_MESOCYCLONE, 0,1.0));
		
		local CQw2pnZmK5F = CNSquirrelAppendage.sq_AppendAppendage(CQhMlBW7, CQhMlBW7, SKILL_MESOCYCLONE, false, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut", false);
		local CQZKgpE3 = CQhMlBW7.getCurrentAnimation();
		local CQzIF4nHtH = sq_GetAttackBoundRect(CQZKgpE3);
		local CQOWbzd = sq_GetBoundingBoxXSize(CQzIF4nHtH);
		local CQ8vNWPgU = CQOWbzd/2;
		if(CQw2pnZmK5F)
		{
			CNSquirrelAppendage.sq_Append(CQw2pnZmK5F, CQhMlBW7, CQhMlBW7);
			local CQWgtDwMSFi = CQw2pnZmK5F.sq_getAuraMaster("mesocyclone");
			if(!CQWgtDwMSFi)
				CQWgtDwMSFi = CQw2pnZmK5F.sq_AddAuraMaster("mesocyclone",CQhMlBW7, CQhMlBW7, 1200, 18, 5, 0);
			CQWgtDwMSFi.setAttractionInfo(300, 300, CQ8vNWPgU.tointeger(), 100);
		}
		
		CQhMlBW7.sq_PlaySound("MESOCYCLONE_SWIRL", 10086);
		break;
	case 2:
		CQhMlBW7.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_MESOCYCLONE][2]);
		break;
	}
	
	local CQV392ku = CQhMlBW7.sq_GetLevelData(SKILL_MESOCYCLONE, 1, CQ5R3d9Ec)*0.01;
	CQhMlBW7.getVar("MESOCYCLONERATE").setBool(0, CQV392ku);
	DemonicLancerSetStaticSpeedEx(CQhMlBW7, "MESOCYCLONERATE");
	
}

function onEndCurrentAni_MesoCyclone(CQYLtk1vov)
{
	if(!CQYLtk1vov) return;
	if(!CQYLtk1vov.isMyControlObject()) return;
	local CQSZ9eS = CQYLtk1vov.getSkillSubState();
	switch(CQSZ9eS)
	{
	case 2:
		CQYLtk1vov.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQYLtk1vov.sq_IntVectClear();
		CQYLtk1vov.sq_IntVectPush(CQSZ9eS + 1);
		CQYLtk1vov.sq_AddSetStatePacket(STATE_MESOCYCLONE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onEndState_MesoCyclone(CQfPPPrAw, CQuuzN6WHcn)
{
	if(!CQfPPPrAw) return;
	if(CQfPPPrAw.getSkillSubState() == 1) CQfPPPrAw.stopSound(10086);
	
	if (CQuuzN6WHcn != STATE_MESOCYCLONE)
		CNSquirrelAppendage.sq_RemoveAppendage(CQfPPPrAw, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut");
}

function onAttack_MesoCyclone(CQMUZhJx, CQnkwqiCI7, CQG65IY, CQhCaV7wy)
{
	if(!CQMUZhJx) return;
	CQMUZhJx.getVar("DemonicLancerDamagers").push_obj_vector(CQnkwqiCI7);
}

function onKeyFrameFlag_MesoCyclone(CQpS4fK6X5h, CQKiEUpK)
{
	if (!CQpS4fK6X5h) return false;
	local CQTmjEg = sq_GetSkillLevel(CQpS4fK6X5h, SKILL_MESOCYCLONE);
	local CQsTHZBk7 = CQpS4fK6X5h.getSkillSubState();
	switch(CQsTHZBk7)
	{
	case 1:
		local CQ67U9O2qUQ = CQpS4fK6X5h.getVar("MesoCycloneCount").getInt(0);
		if(CQ67U9O2qUQ == 0)
		{
			if(CQpS4fK6X5h.isMyControlObject())
			{
				CQpS4fK6X5h.sq_IntVectClear();
				CQpS4fK6X5h.sq_IntVectPush(2);
				CQpS4fK6X5h.sq_AddSetStatePacket(STATE_MESOCYCLONE, STATE_PRIORITY_IGNORE_FORCE, true);
			}
			break;
		}
		CQpS4fK6X5h.resetHitObjectList();
		CQpS4fK6X5h.getVar("MesoCycloneCount").setInt(0, CQ67U9O2qUQ - 1);
		if(CQpS4fK6X5h.isMyControlObject())	sq_SetMyShake(CQpS4fK6X5h, 2, 80);
		break;
	}
	return true;
}

function onProcCon_MesoCyclone(CQeVMvQp)
{
	if(!CQeVMvQp) return;
	ForceUse_DemonicLancerMirage(CQeVMvQp);	
}



function po_setCustomData_MesoCyclone(CQXDuohUxf, CQxofKN)
{
	local CQPqu6tFR = CQxofKN.readDword();			
	local CQ9ldczuW9T = CQxofKN.readDword();		
	local CQt9Au4v = CQxofKN.readDword();			
	
	CQXDuohUxf.getVar().push_vector(CQxofKN.readDword());	
	CQXDuohUxf.getVar().push_vector(CQxofKN.readDword());	

	local CQBdcGHBnO = CQxofKN.readFloat();			
	CQXDuohUxf.getVar().setFloat(0, CQBdcGHBnO);				
	if(CQXDuohUxf.isMyControlObject())
	{
		local CQvMC4u = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQvMC4u);
		sq_IntVectorPush(CQvMC4u, CQt9Au4v);
		CQXDuohUxf.addSetStatePacket(10 + CQ9ldczuW9T, CQvMC4u, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MESOCYCLONE, po_setCustomData_MesoCyclone);


function po_setState_MesoCyclone(CQDHrlcWT, CQRa6WX8oK5, CQiesDaX)
{
	local CQ1c61UIQq = CQDHrlcWT.getTopCharacter();
	if(!CQ1c61UIQq) 
	{
		if(CQDHrlcWT.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQDHrlcWT);
		return;
	}
    switch(CQRa6WX8oK5)
    {
    case 10:
        DemonicLancerPassiveObjectSetAlpha(CQDHrlcWT, CQiesDaX, CQ1c61UIQq, ANI_9_MESOCYCLONE_BODY_START + 75);
		
        break;
    case 11:
        DemonicLancerPassiveObjectSetAlpha(CQDHrlcWT, CQiesDaX, CQ1c61UIQq, ANI_9_MESOCYCLONE_BODY_LOOP + 75);
		CQDHrlcWT.getVar().set_vector(1, CQ1c61UIQq.getVar("MesoCycloneCount").getInt(0));
		
		local CQUfskf = sq_GetCustomAttackInfo(CQDHrlcWT, 29);
		sq_SetCurrentAttackBonusRate(CQUfskf, CQDHrlcWT.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQDHrlcWT, CQUfskf);
		
		local CQH1TeC5c = CNSquirrelAppendage.sq_AppendAppendage(CQ1c61UIQq, CQDHrlcWT, SKILL_MESOCYCLONE, false, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut", false);
		local CQjJJPsssnL = CQDHrlcWT.getCurrentAnimation();
		local CQEsmNkQ = sq_GetAttackBoundRect(CQjJJPsssnL);
		local CQLr2h2 = sq_GetBoundingBoxXSize(CQEsmNkQ);
		local CQlYoqDJZ = CQLr2h2/2;
		if(CQH1TeC5c)
		{
			CNSquirrelAppendage.sq_Append(CQH1TeC5c, CQDHrlcWT, CQDHrlcWT);
			local CQIRgIWpjA8 = CQH1TeC5c.sq_getAuraMaster("mesocyclone");
			if(!CQIRgIWpjA8)
				CQIRgIWpjA8 = CQH1TeC5c.sq_AddAuraMaster("mesocyclone",CQ1c61UIQq, CQDHrlcWT, 1200, 18, 5, 0);
			CQIRgIWpjA8.setAttractionInfo(300, 300, CQlYoqDJZ.tointeger(), 100);
		}
		CQDHrlcWT.sq_PlaySound("MESOCYCLONE_SWIRL", 10086);
        break;
    case 12:
		DemonicLancerPassiveObjectSetAlpha(CQDHrlcWT, CQiesDaX, CQ1c61UIQq, ANI_9_MESOCYCLONE_BODY_END + 75);
		
		CNSquirrelAppendage.sq_RemoveAppendage(CQ1c61UIQq, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut");
		CQDHrlcWT.stopSound(10086);
        break;
    case 13:
		sq_AddDrawOnlyAniFromParent(CQDHrlcWT, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQDHrlcWT.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQDHrlcWT);
        break;
    }
	
	for(local CQ73iCln = 0; CQ73iCln < CQ1c61UIQq.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQ73iCln++)
	{
		local CQeLRf317r = CQ1c61UIQq.getVar("DemonicLancerDamagers").get_obj_vector(CQ73iCln);
		CQeLRf317r = sq_GetCNRDObjectToCollisionObject(CQeLRf317r);
		if(!CQeLRf317r) continue;
		sq_AddHitObject(CQDHrlcWT, CQeLRf317r);
		CQ1c61UIQq.getVar("DemonicLancerDamagers").remove_obj_vector(CQeLRf317r);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MESOCYCLONE, po_setState_MesoCyclone);


function po_onEndCurrentAni_MesoCyclone(CQXODUoFoOG)
{
    local CQxtvEvy = CQXODUoFoOG.getState();
    switch(CQxtvEvy)
    {
    case 13:
        if(CQXODUoFoOG.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQXODUoFoOG);
        break;
    default:
        if(CQXODUoFoOG.isMyControlObject())
            CQXODUoFoOG.addSetStatePacket(CQxtvEvy + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MESOCYCLONE, po_onEndCurrentAni_MesoCyclone);


function po_destroy_MesoCyclone(CQPbVZ8fzw)
{
	local CQ9nW9L = CQPbVZ8fzw.getTopCharacter();
	if(CQ9nW9L) 
		CNSquirrelAppendage.sq_RemoveAppendage(CQ9nW9L, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut");
	CQPbVZ8fzw.stopSound(10086);
}
destroy_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MESOCYCLONE,po_destroy_MesoCyclone);


function po_onKeyFrameFlag_MesoCyclone(CQtj8vpPf, CQB5Woncrqo)
{
	local CQvX8JN8 = CQtj8vpPf.getState();
	switch(CQvX8JN8)
	{
	case 11:
		local CQDAI6PPbg = CQtj8vpPf.getVar().get_vector(1);
		if(CQDAI6PPbg == 0)
		{
			if(CQtj8vpPf.isMyControlObject())
			{
				local CQRulcw = sq_GetGlobalIntVector();
				sq_IntVectorClear(CQRulcw);
				sq_IntVectorPush(CQRulcw, 0);
				CQtj8vpPf.addSetStatePacket(12, CQRulcw, STATE_PRIORITY_AUTO, false, "");
			}
			break;
		}
		CQtj8vpPf.resetHitObjectList();
		CQtj8vpPf.getVar().set_vector(1, CQDAI6PPbg - 1);
		if(CQtj8vpPf.isMyControlObject())	sq_SetMyShake(CQtj8vpPf, 2, 80);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MESOCYCLONE,po_onKeyFrameFlag_MesoCyclone);
