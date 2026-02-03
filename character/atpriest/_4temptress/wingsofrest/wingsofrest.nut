
function checkExecutableSkill_WingsOfRest(CQrmzrcNEHe)
{
	if (!CQrmzrcNEHe) return false;
	local CQCTZS6S = CQrmzrcNEHe.sq_IsUseSkill(SKILL_WINGSOFREST);
	
	if (CQCTZS6S)
	{
		CQrmzrcNEHe.sq_IntVectClear();
		CQrmzrcNEHe.sq_IntVectPush(0);
		CQrmzrcNEHe.sq_AddSetStatePacket(STATE_WINGSOFREST, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WingsOfRest(CQc7wMJvru)
{
	if (!CQc7wMJvru) return false;
	
	return true;
}

function onEndState_WingsOfRest(CQAV5jU9KDR1, CQdDawRCb)
{
	if(!CQAV5jU9KDR1) return;
	local CQyojOVWPtx = CQAV5jU9KDR1.getSkillSubState();
	if(CQdDawRCb != STATE_WINGSOFREST || CQyojOVWPtx == 2)
		sq_SetCurrentPos(CQAV5jU9KDR1, CQAV5jU9KDR1.getVar("set").get_vector(0), CQAV5jU9KDR1.getVar("set").get_vector(1), 0);
}

function onTimeEvent_WingsOfRest(CQNqHBIx, CQbljRq6i8, CQF8HmgIVrMz)
{
	if(!CQNqHBIx) return false;
	local CQgBUsDwl = CQNqHBIx.getObjectManager().getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local CQoGMXW5G68 = CQNqHBIx.getObjectManager().getFieldYPos(450, 0, ENUM_DRAWLAYER_NORMAL);
	
	local CQ1EudlK = CQNqHBIx.getSkillSubState();
	switch(CQbljRq6i8)
	{
	case 0:
		CQNqHBIx.sq_IntVectClear();
		CQNqHBIx.sq_IntVectPush(CQ1EudlK + 1);
		CQNqHBIx.sq_AddSetStatePacket(STATE_WINGSOFREST, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 1:
		CreatePooledObjectAni_ATPriest(CQNqHBIx, "character/priest/effect/animation/atwingsofrest/phase1/wingsofrestphase1_cover_00.ani", 1, CQgBUsDwl,CQoGMXW5G68,CQNqHBIx.getZPos(), CQNqHBIx.getDirection(), false, 1.0, 1.0, false);

		if(CQNqHBIx.isMyControlObject())
			CreatePooledObjectAni_ATPriest(CQNqHBIx, "character/priest/effect/animation/atwingsofrest/phase2/wingsofrestphase2backgrounds_00.ani", 2, CQgBUsDwl,CQoGMXW5G68,CQNqHBIx.getZPos(), CQNqHBIx.getDirection(), false, 1.0, 1.0, false);
		CreatePooledObjectAni_ATPriest(CQNqHBIx, "character/priest/effect/animation/atwingsofrest/phase2/wingsofrestphase2bottom_15.ani", 2, CQgBUsDwl,CQoGMXW5G68,CQNqHBIx.getZPos(), CQNqHBIx.getDirection(), false, 1.0, 1.0, false);
		
		break;
	case 2:
		if(CQNqHBIx.isMyControlObject())	
		{
			CQNqHBIx.sq_StartWrite();
			CQNqHBIx.sq_WriteDword(SKILL_WINGSOFREST);
			CQNqHBIx.sq_WriteDword(0);
			CQNqHBIx.sq_WriteDword(CQNqHBIx.sq_GetBonusRateWithPassive(SKILL_WINGSOFREST, -1, 0, 1.0));
			CQNqHBIx.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		break;
	case 3:
		CQNqHBIx.sq_PlaySound("PW_WINGSOFREST_03");
		break;
	case 4:
		CQgBUsDwl = CQNqHBIx.getObjectManager().getFieldXPos(0, ENUM_DRAWLAYER_NORMAL);
		CQoGMXW5G68 = CQNqHBIx.getObjectManager().getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);
		if(CQNqHBIx.isMyControlObject())
			CreatePooledObjectAni_ATPriest(CQNqHBIx, "etc/ultimateskillani/atpriest_redeemer.ani", 6, CQgBUsDwl,CQoGMXW5G68,CQNqHBIx.getZPos(), 1, false, 1.0, 1.0, false);
		
		break;
	}
	return false;
}

function onEndCurrentAni_WingsOfRest(CQjwfn3EaKj)
{
	if(!CQjwfn3EaKj) return;
	local CQExSpFj = CQjwfn3EaKj.getSkillSubState();
	switch(CQExSpFj)
	{
	case 3:
		CQjwfn3EaKj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQjwfn3EaKj.sq_IntVectClear();
		CQjwfn3EaKj.sq_IntVectPush(CQExSpFj + 1);
		CQjwfn3EaKj.sq_AddSetStatePacket(STATE_WINGSOFREST, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_WingsOfRest(CQ4dYLy2Ym, CQQMA79GLGCw)
{
	if (!CQ4dYLy2Ym) return false;
	local CQLHcYZUh = CQ4dYLy2Ym.getSkillSubState();
	switch(CQLHcYZUh)
	{
	case 0:
		if(CQQMA79GLGCw == 405)	
		{
			if(!IsOnDepravitySevenSins(CQ4dYLy2Ym))
			{
				CQ4dYLy2Ym.setTimeEvent(0,500,1,false);
			}
			CQ4dYLy2Ym.setTimeEvent(1,300,1,false);
			local CQlaCiERyu3 = CQ4dYLy2Ym.getObjectManager();
			if(!CQlaCiERyu3) return true;
			local CQIsrHnN = CQlaCiERyu3.getCollisionObjectNumber();
			local CQ7r65dumd = "character/atpriest/_4temptress/wingsofrest/ap_wingsofrest.nut";
			for(local CQrYsxXYDtPD = 0; CQrYsxXYDtPD < CQIsrHnN; CQrYsxXYDtPD++)
			{
				local CQIsrHnN = CQlaCiERyu3.getCollisionObject(CQrYsxXYDtPD);
				if(CQIsrHnN && CQIsrHnN.isObjectType(17) && CQ4dYLy2Ym.isEnemy(CQIsrHnN) && sq_IsHoldable(CQ4dYLy2Ym,CQIsrHnN) && CQIsrHnN.isInDamagableState(CQ4dYLy2Ym))
				{
					local CQc2KFjAp8J = CNSquirrelAppendage.sq_AppendAppendage(CQIsrHnN, CQ4dYLy2Ym, SKILL_WINGSOFREST, false, CQ7r65dumd, true);
					if(CQc2KFjAp8J)
					{
						sq_HoldAndDelayDie(CQIsrHnN, CQ4dYLy2Ym, true, true, true, 0, 222, ENUM_DIRECTION_NEUTRAL, CQc2KFjAp8J);
						if(!IsOnDepravitySevenSins(CQ4dYLy2Ym))
							CQc2KFjAp8J.getAppendageInfo().setValidTime(5500);
						else
							CQc2KFjAp8J.getAppendageInfo().setValidTime(5000);
					}
				}
			}
		}
		return true;
	case 1:
		if(CQQMA79GLGCw == 433)
		{
			CQ4dYLy2Ym.setTimeEvent(3,400,1,false);
		}
		else if(CQQMA79GLGCw == 526)
		{
			if(!CQ4dYLy2Ym.isMyControlObject()) return true;
			sq_SetMyShake(CQ4dYLy2Ym,15,260);
			sq_flashScreen(CQ4dYLy2Ym,0,180,420,255,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		else if(CQQMA79GLGCw == 531)
		{
			if(!CQ4dYLy2Ym.isMyControlObject()) return true;
			sq_SetMyShake(CQ4dYLy2Ym,2,1500);
		}
		else if(CQQMA79GLGCw == 632)
		{
			if(!CQ4dYLy2Ym.isMyControlObject()) return true;
			sq_flashScreen(CQ4dYLy2Ym,0,0,600,255,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		else if(CQQMA79GLGCw == 446)	
		{
			if(!CQ4dYLy2Ym.isMyControlObject()) return true;
			sq_flashScreen(CQ4dYLy2Ym,0,0,600,255,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 2:
		
		return true;
	}
	return true;
}


function po_setCustomData_WingsOfRest(CQAKT31r, CQdOJTS8eZ)
{
	local CQytmrrXJTW4 = CQdOJTS8eZ.readDword();
		switch(CQytmrrXJTW4)
		{
		case 0:
			local CQNb2ATsv = CQdOJTS8eZ.readDword();
			local CQbhoMJlOKa = "passiveobject/changqing_751675335_new/atpriest/animation/wingsofrest/attackbox.ani";
			local CQF4gji5 = sq_CreateAnimation("",CQbhoMJlOKa);
			CQAKT31r.setCurrentAnimation(CQF4gji5);
			local CQgZDQYKuo = sq_GetCustomAttackInfo(CQAKT31r, 0);
			sq_SetCurrentAttackBonusRate(CQgZDQYKuo, CQNb2ATsv);
			sq_SetCurrentAttackInfo(CQAKT31r, CQgZDQYKuo);
			break;
		}
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_WINGSOFREST, po_setCustomData_WingsOfRest);


function po_onEndCurrentAni_WingsOfRest(CQoPRO7qCGcW)
{
	if(CQoPRO7qCGcW.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQoPRO7qCGcW);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_WINGSOFREST,po_onEndCurrentAni_WingsOfRest);
