
function checkExecutableSkill_FallingDeath(CQhycWW3V)
{
	if (!CQhycWW3V) return false;
	local CQqQ48lb = CQhycWW3V.sq_IsUseSkill(SKILL_FALLINGDEATH);
	if (CQqQ48lb)
	{
		CQhycWW3V.sq_AddSetStatePacket(STATE_FALLINGDEATH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_FallingDeath(CQOjorF)
{
	if (!CQOjorF) return false;
	return true;
}

function onSetState_FallingDeath(CQMxQkR, CQtIgCQ, CQBWofhd6, CQvvgnNVUEp)
{
	if(!CQMxQkR) return;
	local CQDgDEPO = sq_GetSkillLevel(CQMxQkR, SKILL_FALLINGDEATH);

	CQMxQkR.sq_StopMove();
	CQMxQkR.sq_SetCurrentAnimation(ANI_9_FALLINGDEATHSTART_BODY);
	CQMxQkR.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_FallingDeath(CQR3vZzxlj)
{
	if(!CQR3vZzxlj) return;
	if(!CQR3vZzxlj.isMyControlObject()) return;
	CQR3vZzxlj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_FallingDeath(CQiLB84, CQ1OtvGId)
{
	if (!CQiLB84) return false;
	local CQUt9ouwegm = sq_GetSkillLevel(CQiLB84, SKILL_FALLINGDEATH);
	switch(CQ1OtvGId)
	{
	case 404:	
		if(CQiLB84.isMyControlObject())
		{
			local CQHbOJcT = CQiLB84.getObjectManager();
			local CQjn8T6LvB = CQHbOJcT.getFieldZPos(100, CQiLB84.getYPos(), ENUM_DRAWLAYER_NORMAL);
			local CQEjOea = sq_GetDistancePos(CQiLB84.getXPos(), CQiLB84.getDirection(), 250);
			
			local CQ45zAUm4 = CQiLB84.getVar("FallingDeathFiled").get_obj_vector(0);
			CQ45zAUm4 = sq_GetCNRDObjectToCollisionObject(CQ45zAUm4);
			if(CQ45zAUm4 && CQ45zAUm4.isMyControlObject())
				CQ45zAUm4.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
			
			CQiLB84.sq_StartWrite();
			CQiLB84.sq_WriteDword(SKILL_FALLINGDEATH);
			CQiLB84.sq_WriteDword(0);
			CQiLB84.sq_WriteDword(CQiLB84.sq_GetBonusRateWithPassive(SKILL_FALLINGDEATH, STATE_FALLINGDEATH, 0,1.0));	
			CQiLB84.sq_WriteDword(CQiLB84.sq_GetIntData(SKILL_FALLINGDEATH, 2));										
			CQiLB84.sq_WriteDword(CQiLB84.sq_GetLevelData(SKILL_FALLINGDEATH, 1, CQUt9ouwegm));							
			CQiLB84.sq_WriteDword(CQiLB84.sq_GetIntData(SKILL_FALLINGDEATH, 3));										
			CQiLB84.sq_WriteDword(CQiLB84.sq_GetIntData(SKILL_FALLINGDEATH, 4));										
			CQiLB84.sq_WriteDword(CQiLB84.sq_GetIntData(SKILL_FALLINGDEATH, 5));										
			sq_SendCreatePassiveObjectPacketPos(CQiLB84, 24384, 0, CQEjOea, CQiLB84.getYPos(), CQjn8T6LvB);
		}
		break;
	}
	return true;
}


function po_setCustomData_FallingDeath(CQQXZMf3uCj, CQISQhCGCz)
{
	local CQ6i4Qs = CQISQhCGCz.readDword();			
	if(CQ6i4Qs == 0)
	{
		local CQemEOmg = CQQXZMf3uCj.getParent();
		if(!CQemEOmg) 
		{
			if(CQQXZMf3uCj.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQQXZMf3uCj);
			return;
		}
		CQemEOmg.getVar("FallingDeathFiled").push_obj_vector(CQQXZMf3uCj);		
		
		local CQXTjV1N8T = CQISQhCGCz.readDword();
		local CQx7ERD = sq_GetCustomAttackInfo(CQQXZMf3uCj, 130);
		sq_SetCurrentAttackBonusRate(CQx7ERD, CQXTjV1N8T);
		sq_SetCurrentAttackInfo(CQQXZMf3uCj, CQx7ERD);
		
		CQQXZMf3uCj.getVar().push_vector(CQXTjV1N8T);							
		local CQPVhUWvM = CQISQhCGCz.readDword();
		CQQXZMf3uCj.getVar().push_vector(CQPVhUWvM);							
		CQQXZMf3uCj.getVar().push_vector(CQISQhCGCz.readDword());			
		CQQXZMf3uCj.getVar().push_vector(CQISQhCGCz.readDword());			
		CQQXZMf3uCj.getVar().push_vector(CQISQhCGCz.readDword());			
		CQQXZMf3uCj.getVar().push_vector(CQISQhCGCz.readDword());			
		
		local CQ9DGaldcjf = CQQXZMf3uCj.getTopCharacter();
		CQ9DGaldcjf = sq_GetCNRDObjectToCharacter(CQ9DGaldcjf);
		{
			local CQtonX3A = sq_GetIntData(CQ9DGaldcjf, SKILL_ENCROACH, 0)*0.001;			
			CQQXZMf3uCj.getVar("encroach10").setInt(0, (CQXTjV1N8T*CQtonX3A).tointeger());		
			CQQXZMf3uCj.getVar("encroach11").setInt(0, (CQXTjV1N8T*CQtonX3A).tointeger());		
			CQQXZMf3uCj.getVar("encroach12").setInt(0, (CQXTjV1N8T*CQtonX3A).tointeger());		
			CQQXZMf3uCj.getVar("encroach13").setInt(0, (CQXTjV1N8T*CQtonX3A).tointeger());		
		}
		
		local CQBqM9FWgM = CQPVhUWvM/600.0;
		CQQXZMf3uCj.getVar("size").setFloat(0, CQBqM9FWgM);
		
		if(CQQXZMf3uCj.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_FALLINGDEATH);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQPVhUWvM);						
			sq_SendCreatePassiveObjectPacketPos(CQQXZMf3uCj, 24384, 0, CQQXZMf3uCj.getXPos(), CQQXZMf3uCj.getYPos(), 0);
			
			CQQXZMf3uCj.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		}
	}
	else if(CQ6i4Qs == 1)
	{
		sq_SetCurrentAttackInfoFromCustomIndex(CQQXZMf3uCj, 128);
		sq_ChangeDrawLayer(CQQXZMf3uCj, 2);
		local CQBqM9FWgM = CQISQhCGCz.readDword()/600.0;
		CQQXZMf3uCj.getVar("size").setFloat(0, CQBqM9FWgM);
		
		local CQemEOmg = CQQXZMf3uCj.getParent();
		if(!CQemEOmg) 
		{
			if(CQQXZMf3uCj.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQQXZMf3uCj);
			return;
		}
		CQemEOmg.getVar("childObj").push_obj_vector(CQQXZMf3uCj);		
		
		if(CQQXZMf3uCj.isMyControlObject())
			CQQXZMf3uCj.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FALLINGDEATH, po_setCustomData_FallingDeath);


function po_setState_FallingDeath(CQRBAKLIUBN, CQiFd7pw, CQ1pAYn5Tt)
{
    switch(CQiFd7pw)
    {
    case 10:
		local CQUaxud = CQRBAKLIUBN.getCustomAnimation(194);
		local CQHeXHPE9 = CQRBAKLIUBN.getVar("size").getFloat(0);
		CQUaxud.setImageRateFromOriginal(CQHeXHPE9, CQHeXHPE9);
		CQUaxud.setAutoLayerWorkAnimationAddSizeRate(CQHeXHPE9);
		sq_SetAttackBoundingBoxSizeRate(CQUaxud, CQHeXHPE9, CQHeXHPE9, CQHeXHPE9);
		CQRBAKLIUBN.setCurrentAnimation(CQUaxud);
        break;
    case 11:
		local CQUaxud = CQRBAKLIUBN.getCustomAnimation(193);
		local CQHeXHPE9 = CQRBAKLIUBN.getVar("size").getFloat(0);
		CQUaxud.setImageRateFromOriginal(CQHeXHPE9, CQHeXHPE9);
		CQUaxud.setAutoLayerWorkAnimationAddSizeRate(CQHeXHPE9);
		sq_SetAttackBoundingBoxSizeRate(CQUaxud, CQHeXHPE9, CQHeXHPE9, CQHeXHPE9);
		CQRBAKLIUBN.setCurrentAnimation(CQUaxud);
		
		if(!CQRBAKLIUBN.isMyControlObject()) break;
		sq_flashScreen(CQRBAKLIUBN,0, 0, 240, 127, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQRBAKLIUBN, 10, 200);
        break;
    case 12:
		local CQUaxud = CQRBAKLIUBN.getCustomAnimation(195);
		local CQHeXHPE9 = CQRBAKLIUBN.getVar("size").getFloat(0);
		CQUaxud.setImageRateFromOriginal(CQHeXHPE9, CQHeXHPE9);
		CQUaxud.setAutoLayerWorkAnimationAddSizeRate(CQHeXHPE9);
		sq_SetAttackBoundingBoxSizeRate(CQUaxud, CQHeXHPE9, CQHeXHPE9, CQHeXHPE9);
		CQRBAKLIUBN.setCurrentAnimation(CQUaxud);
		CQRBAKLIUBN.setTimeEvent(1, CQRBAKLIUBN.getVar().get_vector(2), 1, false);
		
		CQRBAKLIUBN.setTimeEvent(10, CQRBAKLIUBN.getVar().get_vector(5), 0, false);
		CQRBAKLIUBN.getVar("lancerNum").setInt(0, 0);
		
		local CQIsa2eRh22 = CQRBAKLIUBN.getVar("childObj").get_obj_vector(0);
		CQIsa2eRh22 = sq_GetCNRDObjectToCollisionObject(CQIsa2eRh22);
		if(CQIsa2eRh22 && CQIsa2eRh22.isMyControlObject())
			CQIsa2eRh22.addSetStatePacket(21, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 13:
		CQRBAKLIUBN.stopTimeEvent(10);
		CQRBAKLIUBN.stopTimeEvent(1);
		local CQIsa2eRh22 = CQRBAKLIUBN.getVar("childObj").get_obj_vector(0);
		CQIsa2eRh22 = sq_GetCNRDObjectToCollisionObject(CQIsa2eRh22);
		if(CQIsa2eRh22 && CQIsa2eRh22.isMyControlObject())
			CQIsa2eRh22.addSetStatePacket(22, null, STATE_PRIORITY_AUTO, false, "");
		if(CQRBAKLIUBN.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQRBAKLIUBN);
        break;
    case 20:
		local CQUaxud = CQRBAKLIUBN.getCustomAnimation(188);
		local CQHeXHPE9 = CQRBAKLIUBN.getVar("size").getFloat(0);
		CQUaxud.setImageRateFromOriginal(CQHeXHPE9, CQHeXHPE9);
		CQUaxud.setAutoLayerWorkAnimationAddSizeRate(CQHeXHPE9);
		sq_SetAttackBoundingBoxSizeRate(CQUaxud, CQHeXHPE9, CQHeXHPE9, CQHeXHPE9);
		CQRBAKLIUBN.setCurrentAnimation(CQUaxud);
        break;
    case 21:
		local CQUaxud = CQRBAKLIUBN.getCustomAnimation(190);
		local CQHeXHPE9 = CQRBAKLIUBN.getVar("size").getFloat(0);
		CQUaxud.setImageRateFromOriginal(CQHeXHPE9, CQHeXHPE9);
		CQUaxud.setAutoLayerWorkAnimationAddSizeRate(CQHeXHPE9);
		sq_SetAttackBoundingBoxSizeRate(CQUaxud, CQHeXHPE9, CQHeXHPE9, CQHeXHPE9);
		CQRBAKLIUBN.setCurrentAnimation(CQUaxud);
		CQRBAKLIUBN.setTimeEvent(0, 200, 0, false);
        break;
    case 22:
		CQRBAKLIUBN.removeAllTimeEvent();
		local CQUaxud = CQRBAKLIUBN.getCustomAnimation(189);
		local CQHeXHPE9 = CQRBAKLIUBN.getVar("size").getFloat(0);
		CQUaxud.setImageRateFromOriginal(CQHeXHPE9, CQHeXHPE9);
		CQUaxud.setAutoLayerWorkAnimationAddSizeRate(CQHeXHPE9);
		sq_SetAttackBoundingBoxSizeRate(CQUaxud, CQHeXHPE9, CQHeXHPE9, CQHeXHPE9);
		CQRBAKLIUBN.setCurrentAnimation(CQUaxud);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FALLINGDEATH, po_setState_FallingDeath);


function po_onEndCurrentAni_FallingDeath(CQNbfVR)
{
    local CQbhSRVIJ = CQNbfVR.getState();
    switch(CQbhSRVIJ)
    {
    case 22:
        if(CQNbfVR.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQNbfVR);
        break;
    default:
        if(CQNbfVR.isMyControlObject())
            CQNbfVR.addSetStatePacket(CQbhSRVIJ + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FALLINGDEATH, po_onEndCurrentAni_FallingDeath);


function po_procAppend_FallingDeath(CQF4YUIlRzG)
{
	local CQg5Vaq5 = CQF4YUIlRzG.getState();
	if(CQg5Vaq5 >= 20)
	{
		local CQoXWXgK44 = CQF4YUIlRzG.getParent();
		if(!CQoXWXgK44) 
		{
			if(CQF4YUIlRzG.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQF4YUIlRzG);
			return;
		}
	}
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FALLINGDEATH, po_procAppend_FallingDeath);


function po_onAttack_FallingDeath(CQ2A79F, CQmuIbtjC, CQJU7oz2T2p, CQkkIK4o)
{
	local CQa6l7Gn8o = CQ2A79F.getState();
	switch(CQa6l7Gn8o)
	{
	case 21:
	case 20:
	case 22:
		local CQ5CKcy = CQ2A79F.getParent();
		if(!CQ5CKcy) 
		{
			if(CQ2A79F.isMyControlObject()) 
				sq_SendDestroyPacketPassiveObject(CQ2A79F);
			return;
		}
		if(CQ5CKcy.getVar("damager").is_obj_vector(CQmuIbtjC) || !CQmuIbtjC.isObjectType(17)) break;
		CQ5CKcy.getVar("damager").push_obj_vector(CQmuIbtjC);
        break;
    }
	if(CQa6l7Gn8o > 19)
		onAttack_AddEncroach_1(CQ2A79F, CQmuIbtjC, CQJU7oz2T2p, true, 100);
	else
		onAttack_AddEncroach_2(CQ2A79F, CQmuIbtjC, CQJU7oz2T2p, CQkkIK4o, CQ2A79F.getVar("encroach" + CQa6l7Gn8o.tostring()).getInt(0));
	
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_FALLINGDEATH, po_onAttack_FallingDeath);


