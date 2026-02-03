
function checkExecutableSkill_DreadfulFlame(CQTfbGv7s)
{
	if (!CQTfbGv7s) return false;
	local CQGVIbwsKrhv = CQTfbGv7s.sq_IsUseSkill(SKILL_DREADFULFLAME);
	
	if (CQGVIbwsKrhv)
	{
		CQTfbGv7s.sq_IntVectClear();
		CQTfbGv7s.sq_IntVectPush(0);
		CQTfbGv7s.sq_AddSetStatePacket(STATE_DREADFULFLAME, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DreadfulFlame(CQvxm4SQxn)
{
	if (!CQvxm4SQxn) return false;
	return true;
}

function onSetState_DreadfulFlame(CQDdJzr5JiFo, CQ1MUWTJRNY, CQUH1DJp, CQHai2ij4A)
{
	if(!CQDdJzr5JiFo) return;
	local CQjeRkY2nV33 = CQDdJzr5JiFo.sq_GetVectorData(CQUH1DJp, 0);
	CQDdJzr5JiFo.setSkillSubState(CQjeRkY2nV33);
	local CQEcDe8oA = sq_GetSkillLevel(CQDdJzr5JiFo, SKILL_DREADFULFLAME);
	
	CQDdJzr5JiFo.sq_StopMove();
	switch(CQjeRkY2nV33)
	{
	case 0:
		CQDdJzr5JiFo.setCurrentAnimation(null);
		if(CQDdJzr5JiFo.isMyControlObject())
		{
			CQDdJzr5JiFo.sq_StartWrite();
			CQDdJzr5JiFo.sq_WriteDword(SKILL_DREADFULFLAME);
			CQDdJzr5JiFo.sq_WriteDword(0);
			CQDdJzr5JiFo.sq_WriteDword(CQDdJzr5JiFo.sq_GetBonusRateWithPassive(SKILL_DREADFULFLAME, STATE_DREADFULFLAME, 0,1.0));
			CQDdJzr5JiFo.sq_WriteDword(CQDdJzr5JiFo.sq_GetBonusRateWithPassive(SKILL_DREADFULFLAME, STATE_DREADFULFLAME, 1,1.0));
			CQDdJzr5JiFo.sq_WriteDword(CQDdJzr5JiFo.sq_GetBonusRateWithPassive(SKILL_DREADFULFLAME, STATE_DREADFULFLAME, 2,1.0));
			CQDdJzr5JiFo.sq_WriteDword(CQDdJzr5JiFo.sq_GetBonusRateWithPassive(SKILL_DREADFULFLAME, STATE_DREADFULFLAME, 3,1.0));
			CQDdJzr5JiFo.sq_WriteDword(8);
			CQDdJzr5JiFo.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		break;
	case 1:
		CQDdJzr5JiFo.sq_SetCurrentAnimation(ANI_6_DREADFULFLAMEEND_BODY);
		break;
	}
	CQDdJzr5JiFo.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DreadfulFlame(CQ4RYPLnTId)
{
	if(!CQ4RYPLnTId) return;
	if(!CQ4RYPLnTId.isMyControlObject()) return;
	CQ4RYPLnTId.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}



function po_onTimeEvent_DreadfulFlame(CQQgVNpR, CQL3YhgD9l, CQlLVqBywaJr)
{
    switch(CQL3YhgD9l)
    {
    case 0:
		CQQgVNpR.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DREADFULFLAME, po_onTimeEvent_DreadfulFlame);


function po_onEndCurrentAni_DreadfulFlame(CQIOrIOYG)
{
    local CQ7t7VQVckB = CQIOrIOYG.getState();
    switch(CQ7t7VQVckB)
    {
    case 13:
        if(CQIOrIOYG.isMyControlObject())
		{
			local CQrbIfhP = CQIOrIOYG.getTopCharacter();
			if(CQrbIfhP && CQrbIfhP.getState() == STATE_DREADFULFLAME)
			{
				local CQChlUNr21 = sq_GetGlobalIntVector();
				sq_IntVectorClear(CQChlUNr21);
				sq_IntVectorPush(CQChlUNr21, 1);
				CQrbIfhP.addSetStatePacket(STATE_DREADFULFLAME, CQChlUNr21, STATE_PRIORITY_AUTO, false, "");
			}
            sq_SendDestroyPacketPassiveObject(CQIOrIOYG);
		}
        break;
    case 20:
		if(CQIOrIOYG.isMyControlObject())
           sq_SendDestroyPacketPassiveObject(CQIOrIOYG);
        break;
    case 10:
    case 11:
    case 12:
		if(CQIOrIOYG.isMyControlObject())
           CQIOrIOYG.addSetStatePacket(CQ7t7VQVckB + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQIOrIOYG.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQIOrIOYG);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DREADFULFLAME, po_onEndCurrentAni_DreadfulFlame);


function po_onKeyFrameFlag_DreadfulFlame(CQc4Lat7tbEF, CQAZTZxZZ)
{
	local CQdPK95sjNS = CQc4Lat7tbEF.getState();
	switch(CQdPK95sjNS)
	{
	case 10:
		if(CQAZTZxZZ == 405)
			sq_CreateDrawOnlyObject(CQc4Lat7tbEF, "character/priest/effect/animation/atdreadfulflame/start/startcover_02.ani", 6, true);
		if(CQAZTZxZZ != 406) break;
		if(!CQc4Lat7tbEF.isMyControlObject()) return true;
		sq_SetMyShake(CQc4Lat7tbEF, 10, 300);
		
		return true;
	case 11:
		if(CQAZTZxZZ == 412) 	
		{
			local CQyyqvHl = CQc4Lat7tbEF.getObjectManager().getFieldXPos(-50, ENUM_DRAWLAYER_NORMAL);
			local CQNn3ou47P = CQc4Lat7tbEF.getObjectManager().getFieldYPos(100, 0, ENUM_DRAWLAYER_NORMAL);
			local CQbjpKcJpVq6 = "etc/ultimateskillani/atpriest_inquisitor_neo.ani";
			CreatePooledObjectAni_ATPriest(CQc4Lat7tbEF, CQbjpKcJpVq6, 6, CQyyqvHl,CQNn3ou47P,CQc4Lat7tbEF.getZPos(), 1, true, 1.0, 1.0, false);
			return true;
		}
		if(CQAZTZxZZ != 400) break;
		if(!CQc4Lat7tbEF.isMyControlObject()) return true;
		sq_SetMyShake(CQc4Lat7tbEF, 10, 300);
		
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_DREADFULFLAME);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(115);
		sq_BinaryWriteDword(CQc4Lat7tbEF.getVar().get_vector(0));
		sq_BinaryWriteDword(172);
		sq_SendCreatePassiveObjectPacket(CQc4Lat7tbEF, 24382, 0, 0, 0, 0, CQc4Lat7tbEF.getDirection());
		
		return true;
	case 12:
		if(CQAZTZxZZ != 415) break;
		if(!CQc4Lat7tbEF.isMyControlObject()) return true;
		sq_SetMyShake(CQc4Lat7tbEF, 22, 150);
		
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_DREADFULFLAME);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(117);
		sq_BinaryWriteDword(CQc4Lat7tbEF.getVar().get_vector(1));
		sq_BinaryWriteDword(174);
		sq_SendCreatePassiveObjectPacket(CQc4Lat7tbEF, 24382, 0, 0, 0, 0, CQc4Lat7tbEF.getDirection());
		
		return true;
	case 13:
		if(CQAZTZxZZ == 415)
		{
			if(CQc4Lat7tbEF.isMyControlObject())
			{
				sq_SetMyShake(CQc4Lat7tbEF, 30, 900);
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(SKILL_DREADFULFLAME);
				sq_BinaryWriteDword(1);
				sq_BinaryWriteDword(114);
				sq_BinaryWriteDword(CQc4Lat7tbEF.getVar().get_vector(3));
				sq_BinaryWriteDword(171);
				sq_SendCreatePassiveObjectPacket(CQc4Lat7tbEF, 24382, 0, 0, 0, 0, CQc4Lat7tbEF.getDirection());
			}
			sq_CreateDrawOnlyObject(CQc4Lat7tbEF, "character/priest/effect/animation/atdreadfulflame/end/endback_00.ani", ENUM_DRAWLAYER_NORMAL, true);
		}
		else if(CQAZTZxZZ == 400)
			sq_CreateDrawOnlyObject(CQc4Lat7tbEF, "character/priest/effect/animation/atdreadfulflame/attack3/attack3front_29.ani", ENUM_DRAWLAYER_NORMAL, true);
		if(!CQc4Lat7tbEF.isMyControlObject()) return true;
		if(CQAZTZxZZ == 400)
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_DREADFULFLAME);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(116);
			sq_BinaryWriteDword(CQc4Lat7tbEF.getVar().get_vector(2));
			sq_BinaryWriteDword(173);
			sq_SendCreatePassiveObjectPacket(CQc4Lat7tbEF, 24382, 0, 0, 0, 0, CQc4Lat7tbEF.getDirection());
		}
		else if(CQAZTZxZZ == 401)
		{
			sq_SetMyShake(CQc4Lat7tbEF, 35, 360);
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_DREADFULFLAME);
			sq_BinaryWriteDword(2);
			sq_BinaryWriteDword(114);
			sq_BinaryWriteDword(CQc4Lat7tbEF.getVar().get_vector(3));
			sq_BinaryWriteDword(171);
			sq_SendCreatePassiveObjectPacket(CQc4Lat7tbEF, 24382, 0, 0, 0, 0, CQc4Lat7tbEF.getDirection());
		}
		
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DREADFULFLAME,po_onKeyFrameFlag_DreadfulFlame);


function po_onAttack_DreadfulFlame(CQF6g6XqN, CQ2CFcah, CQmSbuUHH6, CQJiFGfoflIr)
{
	local CQkmb4Cbr = CQF6g6XqN.getTopCharacter();
	if(CQkmb4Cbr) Attack_HolyFlameAdd(CQkmb4Cbr, CQ2CFcah, null, CQJiFGfoflIr, CQF6g6XqN.getVar().get_vector(0));	
	if(sq_IsHoldable(CQF6g6XqN,CQ2CFcah) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQ2CFcah, "character/atpriest/_2inquisitor/dreadfulflame/ap_dreadfulflame.nut") && CQkmb4Cbr)
	{
		local CQaqBzIM33G = CNSquirrelAppendage.sq_AppendAppendage(CQ2CFcah, CQkmb4Cbr, SKILL_DREADFULFLAME, false, "character/atpriest/_2inquisitor/dreadfulflame/ap_dreadfulflame.nut", true);				 
		if(CQaqBzIM33G) 
			sq_HoldAndDelayDie(CQ2CFcah, CQkmb4Cbr, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL , CQaqBzIM33G);
	}
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(STATE_DREADFULFLAME, po_onAttack_DreadfulFlame);


