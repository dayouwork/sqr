
function checkExecutableSkill_PinPointSlash(CQQMDahiOT6)
{
	if (!CQQMDahiOT6) return false;
	local CQ1u7hcMOj = CQQMDahiOT6.sq_IsUseSkill(SKILL_PINPOINTSLASH);
	
	if (CQ1u7hcMOj)
	{
		CQQMDahiOT6.sq_IntVectClear();
		CQQMDahiOT6.sq_IntVectPush(0);
		CQQMDahiOT6.sq_AddSetStatePacket(STATE_PINPOINTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PinPointSlash(CQy9aXoD)
{
	if (!CQy9aXoD) return false;
	return true;
}

function onSetState_PinPointSlash(CQNNj9vbIx, CQbGHbV, CQFEUpIVy, CQgw1KqtXlI)
{
	if(!CQNNj9vbIx) return;
	local CQoxu7gc = CQNNj9vbIx.sq_GetVectorData(CQFEUpIVy, 0);
	CQNNj9vbIx.setSkillSubState(CQoxu7gc);
	local CQ2fMYB8D3 = sq_GetSkillLevel(CQNNj9vbIx, SKILL_PINPOINTSLASH);
	CQNNj9vbIx.getVar("MirageSub").setBool(0, true);

	CQNNj9vbIx.sq_StopMove();
	switch(CQoxu7gc)
	{
	case 0:
		CQNNj9vbIx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PINPOINTSLASH][0]);
		CQNNj9vbIx.getVar("PinPointSlashCount").setInt(0, CQNNj9vbIx.sq_GetIntData(SKILL_PINPOINTSLASH, 21));	
		
		CQNNj9vbIx.getVar("DemonicLancerDamagers").clear_obj_vector();
		CQNNj9vbIx.getVar("MirageInfo").clear_vector();
		CQNNj9vbIx.getVar("MirageInfo").push_vector(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 0,1.0));	
		CQNNj9vbIx.getVar("MirageInfo").push_vector(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 1,1.0));	
		CQNNj9vbIx.getVar("MirageInfo").push_vector(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 4,1.0));	
		CQNNj9vbIx.getVar("MirageInfo").push_vector(CQNNj9vbIx.sq_GetLevelData(SKILL_PINPOINTSLASH, 3, CQ2fMYB8D3));							
		CQNNj9vbIx.getVar("MirageInfo").push_vector(CQNNj9vbIx.getVar("PinPointSlashCount").getInt(0));									
		
		break;
	case 1:
		CQNNj9vbIx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PINPOINTSLASH][1]);
		CQNNj9vbIx.sq_SetCurrentAttackInfo(ATK_9_PINPOINTSLASHATTACK);
		CQNNj9vbIx.sq_SetCurrentAttackBonusRate(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 0,1.0));
		CQNNj9vbIx.sq_PlaySound("PINPOINTSLASH_MULTIPLE", 10087);
		
		local CQm1uSP = CQNNj9vbIx.getVar("PinPointSlashCount").getInt(0);
		if(CQm1uSP > 0) CQNNj9vbIx.getVar("PinPointSlashCount").setInt(0, CQm1uSP - 1);	
		
		CQNNj9vbIx.sq_SetStaticMoveInfo(0, CQNNj9vbIx.sq_GetIntData(SKILL_PINPOINTSLASH, 2), CQNNj9vbIx.sq_GetIntData(SKILL_PINPOINTSLASH, 2), true);
		CQNNj9vbIx.sq_SetMoveDirection(CQNNj9vbIx.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 2:
		CQNNj9vbIx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PINPOINTSLASH][2]);
		CQNNj9vbIx.sq_SetCurrentAttackInfo(ATK_9_PINPOINTSLASHATTACK);
		CQNNj9vbIx.sq_SetCurrentAttackBonusRate(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 0,1.0));
		local CQJJf1zeE = sq_GetCurrentAttackInfo(CQNNj9vbIx);
		if(CQJJf1zeE) sq_SetCurrentAttacknBackForce(CQJJf1zeE, 20);
		
		local CQm1uSP = CQNNj9vbIx.getVar("PinPointSlashCount").getInt(0);
		if(CQm1uSP > 0) CQNNj9vbIx.getVar("PinPointSlashCount").setInt(0, CQm1uSP - 1);	
		
		CQNNj9vbIx.sq_SetStaticMoveInfo(0, CQNNj9vbIx.sq_GetIntData(SKILL_PINPOINTSLASH, 2), CQNNj9vbIx.sq_GetIntData(SKILL_PINPOINTSLASH, 2), true);
		CQNNj9vbIx.sq_SetMoveDirection(CQNNj9vbIx.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 3:
		CQNNj9vbIx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PINPOINTSLASH][3]);
		CQNNj9vbIx.sq_SetCurrentAttackInfo(ATK_9_PINPOINTSLASHFINISHATTACK);
		CQNNj9vbIx.sq_SetCurrentAttackBonusRate(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 4,1.0));
		break;
	case 4:
		CQNNj9vbIx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PINPOINTSLASH][4]);
		CQNNj9vbIx.sq_SetCurrentAttackInfo(ATK_9_PINPOINTSLASHFINISHATTACK);
		CQNNj9vbIx.sq_SetCurrentAttackBonusRate(CQNNj9vbIx.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 4,1.0));
		break;
	}
	DemonicLancerSetStaticSpeed(CQNNj9vbIx);
}

function onEndState_PinPointSlash(CQarcwGL, CQ5YCPyaJu)
{
	if(!CQarcwGL) return;
	local CQwRrBx = CQarcwGL.getSkillSubState();
	if(CQwRrBx == 2 || CQ5YCPyaJu != STATE_PINPOINTSLASH) CQarcwGL.stopSound(10087);
	
}

function onEndCurrentAni_PinPointSlash(CQZ27g53W)
{
	if(!CQZ27g53W) return;
	if(!CQZ27g53W.isMyControlObject()) return;
	local CQzKrqEH4Px = CQZ27g53W.getSkillSubState();
	switch(CQzKrqEH4Px)
	{
	case 3:
		CQZ27g53W.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQZ27g53W.sq_IntVectClear();
		CQZ27g53W.sq_IntVectPush(CQzKrqEH4Px + 1);
		CQZ27g53W.sq_AddSetStatePacket(STATE_PINPOINTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_PinPointSlash(CQOI6sno, CQVWsCd)
{
	if (!CQOI6sno) return false;
	local CQYvTfCMT = sq_GetSkillLevel(CQOI6sno, SKILL_PINPOINTSLASH);
	local CQSbKnsio5y = CQOI6sno.getSkillSubState();
	switch(CQSbKnsio5y)
	{
	case 1:
		switch(CQVWsCd)
		{
		case 402:
		case 404:
			local CQfhqEmb = CQOI6sno.getVar("PinPointSlashCount").getInt(0);
			if(CQfhqEmb == 0)
			{
				if(CQOI6sno.isMyControlObject())
				{
					CQOI6sno.sq_IntVectClear();
					CQOI6sno.sq_IntVectPush(CQSbKnsio5y + 1);
					CQOI6sno.sq_AddSetStatePacket(STATE_PINPOINTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
				}
				break;
			}
			CQOI6sno.resetHitObjectList();
			if(CQfhqEmb > 0) CQOI6sno.getVar("PinPointSlashCount").setInt(0, CQfhqEmb - 1);	
			break;
		}
		if(CQOI6sno.isMyControlObject()) sq_SetMyShake(CQOI6sno, 1, 55);
		break;
	case 2:
		switch(CQVWsCd)
		{
		case 401:
		case 403:
		case 405:
			local CQfhqEmb = CQOI6sno.getVar("PinPointSlashCount").getInt(0);
			if(CQfhqEmb == 0)
			{
				if(CQOI6sno.isMyControlObject())
				{
					CQOI6sno.sq_IntVectClear();
					CQOI6sno.sq_IntVectPush(CQSbKnsio5y + 1);
					CQOI6sno.sq_AddSetStatePacket(STATE_PINPOINTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
				}
				break;
			}
			CQOI6sno.resetHitObjectList();
			if(CQfhqEmb > 0) CQOI6sno.getVar("PinPointSlashCount").setInt(0, CQfhqEmb - 1);	
			break;
		case 400:
			sq_AddDrawOnlyAniFromParent(CQOI6sno,"character/demoniclancer/effect/animation/pinpointslash/dust/dust_1.ani", 0 , -1,0);
			break;
		}
		if(CQOI6sno.isMyControlObject() && CQVWsCd != 400) sq_SetMyShake(CQOI6sno, 1, 60);
		break;
	case 3:
		switch(CQVWsCd)
		{
		case 403:
			if(CQOI6sno.isMyControlObject()) sq_SetMyShake(CQOI6sno, 10, 300);
			break;
		case 404:
			sq_CreateDrawOnlyObject(CQOI6sno, "character/demoniclancer/effect/animation/pinpointslash/effect_dust.ani", ENUM_DRAWLAYER_NORMAL, true);
			break;
		}
		break;
	}
	return true;
}

function onAttack_PinPointSlash(CQNXo8S, CQbA2vrt, CQFuoiTxso, CQgURJ2)
{
	if(!CQNXo8S || CQgURJ2)	return false;
	if(!CQbA2vrt.isObjectType(17)) 	return false;
	local CQokD6DOt = CQNXo8S.getSkillSubState();
	local CQ26vxYwZu3 = CQNXo8S.getXDistance(CQbA2vrt);	
	
	CQNXo8S.getVar("DemonicLancerDamagers").push_obj_vector(CQbA2vrt);
	
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQbA2vrt, "character/demoniclancer/2_vanguard/pinpointslash/ap_pinpointslash.nut"))
	{
		local CQmCBy86 = CNSquirrelAppendage.sq_AppendAppendage(CQbA2vrt, CQNXo8S, SKILL_PINPOINTSLASH, false, "character/demoniclancer/2_vanguard/pinpointslash/ap_pinpointslash.nut", true);
		CQmCBy86.getVar("info").setInt(0, 0);
	}
		
	local CQmCBy86 = CNSquirrelAppendage.sq_GetAppendage(CQbA2vrt, "character/demoniclancer/2_vanguard/pinpointslash/ap_pinpointslash.nut");
	local CQki83p = sq_GetSkillLevel(CQNXo8S, SKILL_PINPOINTSLASH);
	
	switch(CQokD6DOt)
	{
	case 1:
	case 2:
		if(CQ26vxYwZu3 > 200)	
			CQNXo8S.sq_SetCurrentAttackBonusRate(CQNXo8S.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 1,1.0));
		
		local CQamWlbkp = CQNXo8S.sq_GetLevelData(SKILL_PINPOINTSLASH, 3, CQki83p);							
		local CQ5T8r93NxK = CQmCBy86.getVar("info").getInt(0);		
		CQmCBy86.getVar("info").setInt(0, CQ5T8r93NxK + CQamWlbkp);		
		break;
	case 3:
		local CQamWlbkp = CQmCBy86.getVar("info").getInt(0);
		CQNXo8S.sq_SetCurrentAttackBonusRate(CQNXo8S.sq_GetBonusRateWithPassive(SKILL_PINPOINTSLASH, STATE_PINPOINTSLASH, 4,1.0) + CQamWlbkp);
		break;
	}

	return true;
}

function onProcCon_PinPointSlash(CQZVz1QUJ5)
{
	if(!CQZVz1QUJ5) return;
	ForceUse_DemonicLancerMirage(CQZVz1QUJ5);	
	
}


function po_setCustomData_PinPointSlash(CQzFLjh, CQWpQwNGI)
{
	local CQVE4PAu = CQWpQwNGI.readDword();			
	local CQYwEBevbU = CQWpQwNGI.readDword();		
	local CQSx4g5 = CQWpQwNGI.readDword();			
	
	CQzFLjh.getVar().push_vector(CQWpQwNGI.readDword());	
	CQzFLjh.getVar().push_vector(CQWpQwNGI.readDword());	
	CQzFLjh.getVar().push_vector(CQWpQwNGI.readDword());	
	CQzFLjh.getVar().push_vector(CQWpQwNGI.readDword());	
	CQzFLjh.getVar().push_vector(CQWpQwNGI.readDword());	
	
	local CQfdpmHAk = CQWpQwNGI.readFloat();			
	CQzFLjh.getVar().setFloat(0, CQfdpmHAk);				
	if(CQzFLjh.isMyControlObject())
	{
		local CQuMhsuWibX = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQuMhsuWibX);
		sq_IntVectorPush(CQuMhsuWibX, CQSx4g5);
		CQzFLjh.addSetStatePacket(10 + CQYwEBevbU, CQuMhsuWibX, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PINPOINTSLASH, po_setCustomData_PinPointSlash);


function po_setState_PinPointSlash(CQMHGCc9, CQnand6CQB, CQGeNnJ)
{
	local CQhcyEUzc = CQMHGCc9.getTopCharacter();
	if(!CQhcyEUzc) 
	{
		if(CQMHGCc9.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQMHGCc9);
		return;
	}
    switch(CQnand6CQB)
    {
    case 10:
        DemonicLancerPassiveObjectSetAlpha(CQMHGCc9, CQGeNnJ, CQhcyEUzc, ANI_9_PINPOINTSLASH_BODY_READY + 75);
		
        break;
    case 11:
        DemonicLancerPassiveObjectSetAlpha(CQMHGCc9, CQGeNnJ, CQhcyEUzc, ANI_9_PINPOINTSLASH_BODY_START + 75);
		CQMHGCc9.getVar().set_vector(4, CQhcyEUzc.getVar("PinPointSlashCount").getInt(0));
		
		local CQpfdLf6sCO = sq_GetCustomAttackInfo(CQMHGCc9, 37);
		sq_SetCurrentAttackBonusRate(CQpfdLf6sCO, CQMHGCc9.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQMHGCc9, CQpfdLf6sCO);
		CQMHGCc9.sq_PlaySound("PINPOINTSLASH_MULTIPLE", 10087);
        break;
    case 12:
        DemonicLancerPassiveObjectSetAlpha(CQMHGCc9, CQGeNnJ, CQhcyEUzc, ANI_9_PINPOINTSLASH_BODY_LOOP + 75);
		CQMHGCc9.getVar().set_vector(4, CQhcyEUzc.getVar("PinPointSlashCount").getInt(0));
		
		local CQpfdLf6sCO = sq_GetCustomAttackInfo(CQMHGCc9, 37);
		sq_SetCurrentAttackBonusRate(CQpfdLf6sCO, CQMHGCc9.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQMHGCc9, CQpfdLf6sCO);
        break;
    case 13:
        DemonicLancerPassiveObjectSetAlpha(CQMHGCc9, CQGeNnJ, CQhcyEUzc, ANI_9_PINPOINTSLASH_BODY_FINISHATTACK + 75);
		local CQpfdLf6sCO = sq_GetCustomAttackInfo(CQMHGCc9, 38);
		sq_SetCurrentAttackBonusRate(CQpfdLf6sCO, CQMHGCc9.getVar().get_vector(2));
		sq_SetCurrentAttackInfo(CQMHGCc9, CQpfdLf6sCO);
		CQMHGCc9.stopSound(10087);
        break;
    case 14:
		sq_AddDrawOnlyAniFromParent(CQMHGCc9, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQMHGCc9.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQMHGCc9);
        break;
    }
	
	for(local CQKIPiq = 0; CQKIPiq < CQhcyEUzc.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQKIPiq++)
	{
		local CQTWxJgJn = CQhcyEUzc.getVar("DemonicLancerDamagers").get_obj_vector(CQKIPiq);
		CQTWxJgJn = sq_GetCNRDObjectToCollisionObject(CQTWxJgJn);
		if(!CQTWxJgJn) continue;
		sq_AddHitObject(CQMHGCc9, CQTWxJgJn);
		CQhcyEUzc.getVar("DemonicLancerDamagers").remove_obj_vector(CQTWxJgJn);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PINPOINTSLASH, po_setState_PinPointSlash);


function po_destroy_PinPointSlash(CQsvX5DpAEr)
{
	CQsvX5DpAEr.stopSound(10087);
}
destroy_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PINPOINTSLASH,po_destroy_PinPointSlash);


function po_onEndCurrentAni_PinPointSlash(CQ6gexWU)
{
    local CQe36yl2oU = CQ6gexWU.getState();
    switch(CQe36yl2oU)
    {
    case 14:
        if(CQ6gexWU.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQ6gexWU);
        break;
    default:
        if(CQ6gexWU.isMyControlObject())
            CQ6gexWU.addSetStatePacket(CQe36yl2oU + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PINPOINTSLASH, po_onEndCurrentAni_PinPointSlash);


function po_onKeyFrameFlag_PinPointSlash(CQXLwF3, CQxZ53Fuw)
{
	local CQtPaltR = CQXLwF3.getState();
	switch(CQtPaltR)
	{
	case 11:
		switch(CQxZ53Fuw)
		{
		case 402:
		case 404:
			local CQBykr9BfS = CQXLwF3.getVar().get_vector(4);
			if(CQBykr9BfS == 0)
			{
				if(CQXLwF3.isMyControlObject())
				{
					local CQvnJSZ = sq_GetGlobalIntVector();
					sq_IntVectorClear(CQvnJSZ);
					sq_IntVectorPush(CQvnJSZ, 0);
					CQXLwF3.addSetStatePacket(13, CQvnJSZ, STATE_PRIORITY_AUTO, false, "");
				}
				break;
			}
			CQXLwF3.resetHitObjectList();
			CQXLwF3.getVar().set_vector(4, CQBykr9BfS - 1);	
			break;
		}
		if(CQXLwF3.isMyControlObject()) sq_SetMyShake(CQXLwF3, 1, 55);
		break;
	case 12:
		switch(CQxZ53Fuw)
		{
		case 401:
		case 403:
		case 405:
			local CQBykr9BfS = CQXLwF3.getVar().get_vector(4);
			if(CQBykr9BfS == 0)
			{
				if(CQXLwF3.isMyControlObject())
				{
					local CQvnJSZ = sq_GetGlobalIntVector();
					sq_IntVectorClear(CQvnJSZ);
					sq_IntVectorPush(CQvnJSZ, 0);
					CQXLwF3.addSetStatePacket(13, CQvnJSZ, STATE_PRIORITY_AUTO, false, "");
				}
				break;
			}
			CQXLwF3.resetHitObjectList();
			CQXLwF3.getVar().set_vector(4, CQBykr9BfS - 1);	
			break;
		case 400:
			sq_AddDrawOnlyAniFromParent(CQXLwF3,"character/demoniclancer/effect/animation/pinpointslash/dust/dust_1.ani", 0 , -1,0);
			break;
		}
		if(CQXLwF3.isMyControlObject() && CQxZ53Fuw != 400) sq_SetMyShake(CQXLwF3, 1, 60);
		break;
	case 13:
		switch(CQxZ53Fuw)
		{
		case 403:
			if(CQXLwF3.isMyControlObject()) sq_SetMyShake(CQXLwF3, 10, 300);
			break;
		case 404:
			sq_CreateDrawOnlyObject(CQXLwF3, "character/demoniclancer/effect/animation/pinpointslash/effect_dust.ani", ENUM_DRAWLAYER_NORMAL, true);
			break;
		}
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PINPOINTSLASH,po_onKeyFrameFlag_PinPointSlash);


function po_onAttack_PinPointSlash(CQiXiwdX, CQ1A1OXrjz, CQUuuBw, CQHmfgjZ7)
{
	if(!CQiXiwdX || CQHmfgjZ7)	return false;
	if(!CQ1A1OXrjz.isObjectType(17)) 	return false;
	local CQhTSmMsqq = CQiXiwdX.getXDistance(CQ1A1OXrjz);	
	local CQYGEXLaRu = CQiXiwdX.getState();
	
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQ1A1OXrjz, "character/demoniclancer/2_vanguard/pinpointslash/ap_pinpointslash.nut"))
	{
		local CQZnFwM4 = CNSquirrelAppendage.sq_AppendAppendage(CQ1A1OXrjz, CQiXiwdX, SKILL_PINPOINTSLASH, false, "character/demoniclancer/2_vanguard/pinpointslash/ap_pinpointslash.nut", true);
		CQZnFwM4.getVar("info").setInt(0, 0);
	}
		
	local CQZnFwM4 = CNSquirrelAppendage.sq_GetAppendage(CQ1A1OXrjz, "character/demoniclancer/2_vanguard/pinpointslash/ap_pinpointslash.nut");
    switch(CQYGEXLaRu)
    {
    case 11:
    case 12:
		if(CQhTSmMsqq > 200)	
		{
			local CQKo7nJp = sq_GetCurrentAttackInfo(CQiXiwdX);
			sq_SetCurrentAttackBonusRate(CQKo7nJp, CQiXiwdX.getVar().get_vector(1));
		}
		
		local CQTqrpihrM = CQiXiwdX.getVar().get_vector(3);							
		local CQsl7LY = CQZnFwM4.getVar("info").getInt(0);		
		CQZnFwM4.getVar("info").setInt(0, CQsl7LY + CQTqrpihrM);		
        break;
    case 13:
		local CQTqrpihrM = CQZnFwM4.getVar("info").getInt(0);
		local CQKo7nJp = sq_GetCurrentAttackInfo(CQiXiwdX);
		sq_SetCurrentAttackBonusRate(CQKo7nJp, CQiXiwdX.getVar().get_vector(2) + CQTqrpihrM);
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_PINPOINTSLASH, po_onAttack_PinPointSlash);
