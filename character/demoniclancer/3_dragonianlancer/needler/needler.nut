
function checkExecutableSkill_Needler(CQ1k4CJwG)
{
	if (!CQ1k4CJwG) return false;
	local CQypFo8 = CQ1k4CJwG.sq_IsUseSkill(SKILL_NEEDLER);
	
	if (CQypFo8)
	{
		CQ1k4CJwG.sq_AddSetStatePacket(STATE_NEEDLER, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Needler(CQNQbJL4G)
{
	if (!CQNQbJL4G) return false;
	return true;
}
	
function onSetState_Needler(CQbzD6pa9Ht, CQF9vcbm, CQgNBy9h1U, CQoGtGO)
{
	if(!CQbzD6pa9Ht) return;
	local CQ2E94QiL = sq_GetSkillLevel(CQbzD6pa9Ht, SKILL_NEEDLER);

	CQbzD6pa9Ht.sq_StopMove();
	CQbzD6pa9Ht.sq_SetCurrentAnimation(ANI_9_NEEDLER_BODY);
	CQbzD6pa9Ht.sq_PlaySound("NEEDLER_SWISH");
	CQbzD6pa9Ht.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Needler(CQmwOljbhbY)
{
	if(!CQmwOljbhbY) return;
	if(!CQmwOljbhbY.isMyControlObject()) return;
	CQmwOljbhbY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_Needler(CQJxzWMM, CQ5dZSA)
{
	if (!CQJxzWMM) return false;
	local CQwMz1etm = sq_GetSkillLevel(CQJxzWMM, SKILL_NEEDLER);
	switch(CQ5dZSA)
	{
	case 403:
		if(CQJxzWMM.isMyControlObject())
		{
			for(local CQZHZk5dBPi = 0; CQZHZk5dBPi < CQJxzWMM.sq_GetIntData(SKILL_NEEDLER, 2); CQZHZk5dBPi++)
			{
				CQJxzWMM.sq_StartWrite();
				CQJxzWMM.sq_WriteDword(SKILL_NEEDLER);
				CQJxzWMM.sq_WriteDword(CQJxzWMM.sq_GetBonusRateWithPassive(SKILL_NEEDLER, STATE_NEEDLER, 0,1.0));
				CQJxzWMM.sq_WriteDword(CQZHZk5dBPi);
				CQJxzWMM.sq_SendCreatePassiveObjectPacket(24384, 0, 15, 0, 0);
			}
		}
		return true;
	}
	return true;
}


function po_setCustomData_Needler(CQzsQwHV, CQOI4PuOGw)
{
    local CQ8WENc = sq_GetCustomAttackInfo(CQzsQwHV, 66);
    sq_SetCurrentAttackBonusRate(CQ8WENc, CQOI4PuOGw.readDword());
    sq_SetCurrentAttackInfo(CQzsQwHV, CQ8WENc);
	setCurrentAnimationFromCutomIndex(CQzsQwHV, 79);
	CQzsQwHV.sq_SetMoveParticle( "particle/stright.ptl", 0.0, 0.0);
	sq_SetSpeedToMoveParticle(CQzsQwHV, 0, 100);
	local CQWvjg67e = CQOI4PuOGw.readDword();
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_NEEDLER, po_setCustomData_Needler);


function po_setState_Needler(CQVgHqJL2qn, CQY3nImw, CQSLGCRTO3)
{
    switch(CQY3nImw)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQVgHqJL2qn, 8);
        CQVgHqJL2qn.sq_SetMoveParticle( "particle/serverntlancejumpshoot.ptl", 0.0, 0.0);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQVgHqJL2qn, 7);
        CQVgHqJL2qn.setTimeEvent(0, CQVgHqJL2qn.getVar().get_vector(3), 1, false);
		
        break;
    case 12:
		CQVgHqJL2qn.stopTimeEvent(0);
		CQVgHqJL2qn.sq_RemoveMoveParticle();
        local CQfOnfV = CQVgHqJL2qn.getCustomAnimation(5);
        local CQutMnIEu = CQVgHqJL2qn.getVar().get_vector(2) / 100.0;
        CQfOnfV.setImageRateFromOriginal(CQutMnIEu, CQutMnIEu);
        CQfOnfV.setAutoLayerWorkAnimationAddSizeRate(CQutMnIEu);
        sq_SetAttackBoundingBoxSizeRate(CQfOnfV, CQutMnIEu, CQutMnIEu, CQutMnIEu);
        CQVgHqJL2qn.setCurrentAnimation(CQfOnfV);

        local CQMbyEqmCfg = sq_GetCustomAttackInfo(CQVgHqJL2qn, 4);
        sq_SetCurrentAttackPower(CQMbyEqmCfg, CQVgHqJL2qn.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQVgHqJL2qn, CQMbyEqmCfg);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_NEEDLER, po_setState_Needler);


function po_onEndCurrentAni_Needler(CQnhdZg3)
{
	if(CQnhdZg3.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQnhdZg3);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_NEEDLER, po_onEndCurrentAni_Needler);
