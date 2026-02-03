
function checkExecutableSkill_HeavySin(CQxIovM52xd)
{
	if (!CQxIovM52xd) return false;
	local CQPWgiAK = CQxIovM52xd.sq_IsUseSkill(SKILL_HEAVYSIN);
	
	if (CQPWgiAK)
	{
		CQxIovM52xd.sq_IntVectClear();
		CQxIovM52xd.sq_IntVectPush(0);
		CQxIovM52xd.sq_AddSetStatePacket(STATE_HEAVYSIN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HeavySin(CQ9bDJeEZ5)
{
	if (!CQ9bDJeEZ5) return false;
	return true;
}


function onSetState_HeavySin(CQthv65kjQHo, CQD4BxH2uab, CQRZtyuG, CQiP9GcUqU)
{
	if(!CQthv65kjQHo) return;
	local CQ1yO37RFG53 = CQthv65kjQHo.sq_GetVectorData(CQRZtyuG, 0);
	CQthv65kjQHo.setSkillSubState(CQ1yO37RFG53);
	local CQUn8lKNx = sq_GetSkillLevel(CQthv65kjQHo, SKILL_HEAVYSIN);
	
	local CQHjOrmuabg = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensins_lust.nut";	
	local CQjkzSRY = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensins_idle.nut";	
	local CQE6Z1VBrd = CNSquirrelAppendage.sq_IsAppendAppendage(CQthv65kjQHo, CQjkzSRY);	
	
	local CQ4CQjIAKYLr = sq_getGrowType(CQthv65kjQHo);
	local CQQS4wqrb = CQthv65kjQHo.sq_GetBonusRateWithPassive(SKILL_HEAVYSIN, STATE_HEAVYSIN, 0, 1.0);
	local CQLiEPg8P71 = 100;
	local CQlmjBDX = CQE6Z1VBrd ? sq_GetLevelData(CQthv65kjQHo,SKILL_HEAVYSIN, 1, CQUn8lKNx):0;
	local CQITpgWIiI = CQE6Z1VBrd ? sq_GetLevelData(CQthv65kjQHo,SKILL_HEAVYSIN, 2, CQUn8lKNx):0;
	local CQ78hqzlV5sF = CQE6Z1VBrd ? sq_GetLevelData(CQthv65kjQHo,SKILL_HEAVYSIN, 3, CQUn8lKNx):0;
	local CQeBGs45Q = CQE6Z1VBrd ? sq_GetLevelData(CQthv65kjQHo,SKILL_HEAVYSIN, 4, CQUn8lKNx):0;
	local CQXFnCGKGa = CQE6Z1VBrd ? sq_GetLevelData(CQthv65kjQHo,SKILL_HEAVYSIN, 5, CQUn8lKNx):0;
	
	local CQxpMdyqd3vv = 0;
	local CQPQyn9ja = sq_GetLevelData(CQthv65kjQHo, SKILL_THESEVENDEADLYSINS, 15, sq_GetSkillLevel(CQthv65kjQHo, SKILL_THESEVENDEADLYSINS));
	local CQ9zdEZ21Ge = sq_GetLevelData(CQthv65kjQHo, SKILL_THESEVENDEADLYSINS, 18, sq_GetSkillLevel(CQthv65kjQHo, SKILL_THESEVENDEADLYSINS));
	local CQv9ALEo = sq_GetLevelData(CQthv65kjQHo, SKILL_THESEVENDEADLYSINS, 10, sq_GetSkillLevel(CQthv65kjQHo, SKILL_THESEVENDEADLYSINS))/10;
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQthv65kjQHo, CQHjOrmuabg))	
	{
		local CQDNd8nnLboG = CNSquirrelAppendage.sq_GetAppendage(CQthv65kjQHo, CQHjOrmuabg);
		local CQRGAvd1h = CQDNd8nnLboG.getVar("info").get_vector(8)*0.01;
		CQQS4wqrb += (CQQS4wqrb*CQRGAvd1h).tointeger();
	}
	
	switch(CQ1yO37RFG53)
	{
	case 0:
		CQthv65kjQHo.sq_StopMove();
		if(IsOnDepravitySevenSins(CQthv65kjQHo))
			CQthv65kjQHo.setCurrentAnimation(CQthv65kjQHo.getVar().GetAnimationMap("heavysin_demonization", "character/priest/atanimation/heavysin_demonization.ani"));
		else
			CQthv65kjQHo.sq_SetCurrentAnimation(ANI_ATPRIEST_HEAVYSIN_READY_BODY);
		
		CQthv65kjQHo.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
		local CQiExiXDydP = CQthv65kjQHo.sq_GetDelaySum();
		CQthv65kjQHo.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		local CQ1wXJey = CQthv65kjQHo.sq_GetDelaySum();
		local CQUee5kfmP = CQiExiXDydP.tofloat()/CQ1wXJey.tofloat();
		CQthv65kjQHo.getVar("speedrate").setFloat(0, CQUee5kfmP);
		
		if(IsOnHolyFlame(CQthv65kjQHo))
			CQthv65kjQHo.sq_AddStateLayerAnimation(4,CQthv65kjQHo.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/heavysin_ready_body.ani"), 0, 0);
		
		if(IsOnDepravitySevenSins(CQthv65kjQHo))
		{
			if(CQthv65kjQHo.isMyControlObject())
			{
				local CQHc6x1BB7UT = CQthv65kjQHo.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
				if(CQHc6x1BB7UT)
				{
					CQxpMdyqd3vv = CQHc6x1BB7UT.getRemainLoadNumber();
					CQHc6x1BB7UT.decreaseLoadCount(sq_GetSkillLevel(CQthv65kjQHo, SKILL_FIRSTPRANA) > 0 ? (CQxpMdyqd3vv - 1):CQxpMdyqd3vv);
				}
				CQthv65kjQHo.sq_StartWrite();
				CQthv65kjQHo.sq_WriteDword(SKILL_HEAVYSIN);
				CQthv65kjQHo.sq_WriteDword(CQLiEPg8P71);
				CQthv65kjQHo.sq_WriteDword(CQQS4wqrb);
				CQthv65kjQHo.sq_WriteDword(CQlmjBDX);
				CQthv65kjQHo.sq_WriteDword(CQITpgWIiI);
				CQthv65kjQHo.sq_WriteDword(CQ78hqzlV5sF);
				CQthv65kjQHo.sq_WriteDword(CQeBGs45Q);
				CQthv65kjQHo.sq_WriteDword(CQXFnCGKGa);
				CQthv65kjQHo.sq_WriteDword(CQxpMdyqd3vv);
				CQthv65kjQHo.sq_WriteDword(CQPQyn9ja + CQ9zdEZ21Ge*CQxpMdyqd3vv);
				CQthv65kjQHo.sq_WriteDword(CQv9ALEo);
				CQthv65kjQHo.sq_WriteBool(IsOnDepravitySevenSins(CQthv65kjQHo));
				CQthv65kjQHo.sq_WriteBool(CNSquirrelAppendage.sq_IsAppendAppendage(CQthv65kjQHo, CQHjOrmuabg));
				CQthv65kjQHo.sq_WriteBool(CQHc6x1BB7UT ? true:false);
				CQthv65kjQHo.sq_WriteFloat(CQUee5kfmP*100.0);
				CQthv65kjQHo.sq_SendCreatePassiveObjectPacket(24382, 0, 110, 0, 0);
			}
		}
		break;
	case 1:
		CQthv65kjQHo.sq_SetCurrentAnimation(ANI_ATPRIEST_HEAVYSIN_ATTACK_BODY);
		if(IsOnHolyFlame(CQthv65kjQHo))
			CQthv65kjQHo.sq_AddStateLayerAnimation(4,CQthv65kjQHo.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/heavysin_attack_body.ani"), 0, 0);
		
		if(CQthv65kjQHo.isMyControlObject())
		{
			local CQHc6x1BB7UT = CQthv65kjQHo.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
			if(CQHc6x1BB7UT)
			{
				CQxpMdyqd3vv = CQHc6x1BB7UT.getRemainLoadNumber();
				CQHc6x1BB7UT.decreaseLoadCount(sq_GetSkillLevel(CQthv65kjQHo, SKILL_FIRSTPRANA) > 0 ? (CQxpMdyqd3vv - 1):CQxpMdyqd3vv);
			}
			CQthv65kjQHo.sq_StartWrite();
			CQthv65kjQHo.sq_WriteDword(SKILL_HEAVYSIN);
			CQthv65kjQHo.sq_WriteDword(CQLiEPg8P71);
			CQthv65kjQHo.sq_WriteDword(CQQS4wqrb);
			CQthv65kjQHo.sq_WriteDword(CQlmjBDX);
			CQthv65kjQHo.sq_WriteDword(CQITpgWIiI);
			CQthv65kjQHo.sq_WriteDword(CQ78hqzlV5sF);
			CQthv65kjQHo.sq_WriteDword(CQeBGs45Q);
			CQthv65kjQHo.sq_WriteDword(CQXFnCGKGa);
			CQthv65kjQHo.sq_WriteDword(CQxpMdyqd3vv);
			CQthv65kjQHo.sq_WriteDword(CQPQyn9ja + CQ9zdEZ21Ge*CQxpMdyqd3vv);
			CQthv65kjQHo.sq_WriteDword(CQv9ALEo);
			CQthv65kjQHo.sq_WriteBool(IsOnDepravitySevenSins(CQthv65kjQHo));
			CQthv65kjQHo.sq_WriteBool(CNSquirrelAppendage.sq_IsAppendAppendage(CQthv65kjQHo, CQHjOrmuabg));
			CQthv65kjQHo.sq_WriteBool(CQHc6x1BB7UT ? true:false);
			CQthv65kjQHo.sq_WriteFloat(CQthv65kjQHo.getVar("speedrate").getFloat(0)*100.0);
			CQthv65kjQHo.sq_SendCreatePassiveObjectPacket(24382, 0, 110, 0, 0);
		}
		break;
	}
	CQthv65kjQHo.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_HeavySin(CQE2kFrcEIt)
{
	if(!CQE2kFrcEIt) return;
	if(!CQE2kFrcEIt.isMyControlObject()) return;
	local CQ4Ka3T8 = CQE2kFrcEIt.getSkillSubState();
	switch(CQ4Ka3T8)
	{
	case 1:
		CQE2kFrcEIt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		if(IsOnDepravitySevenSins(CQE2kFrcEIt))
		{
			CQE2kFrcEIt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQE2kFrcEIt.sq_IntVectClear();
		CQE2kFrcEIt.sq_IntVectPush(CQ4Ka3T8 + 1);
		CQE2kFrcEIt.sq_AddSetStatePacket(STATE_HEAVYSIN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_setCustomData_HeavySin(CQQIklJZeq, CQLWJrieJJhy)
{
	local CQlvUSYlv = CQLWJrieJJhy.readDword() / 100.0;
	
	local CQIg1174OUY = sq_GetCustomAttackInfo(CQQIklJZeq, 0);
    sq_SetCurrentAttackBonusRate(CQIg1174OUY, CQLWJrieJJhy.readDword());
	sq_SetChangeStatusIntoAttackInfoWithEtc(CQIg1174OUY, 0, 0 , CQLWJrieJJhy.readDword()
	, CQLWJrieJJhy.readDword(), CQLWJrieJJhy.readDword(), CQLWJrieJJhy.readDword(), CQLWJrieJJhy.readDword());
	sq_SetCurrentAttackInfo(CQQIklJZeq, CQIg1174OUY);
	
	local CQ73ijLa = CQLWJrieJJhy.readDword();
	CQQIklJZeq.getVar("addCount").setInt(0, CQ73ijLa);
	CQQIklJZeq.getVar("addCount").setInt(1, CQLWJrieJJhy.readDword());	
	CQQIklJZeq.getVar("addCount").setInt(2, CQLWJrieJJhy.readDword());	
	
	local CQrLRwpqu1 = CQLWJrieJJhy.readBool();
	local CQCODOgjCb2J = CQLWJrieJJhy.readBool();
	CQQIklJZeq.getVar("hp").setBool(0, CQCODOgjCb2J);
	CQQIklJZeq.getVar("hp").setBool(1, false);
	CQQIklJZeq.getVar("hp").setBool(2, CQLWJrieJJhy.readBool());
	local CQctfBBHq = CQLWJrieJJhy.readFloat();
	CQQIklJZeq.getVar().setFloat(0, CQlvUSYlv);
	
	local CQAbSgOoF9d = CQQIklJZeq.getCustomAnimation(CQrLRwpqu1 ? 155:0);
	CQAbSgOoF9d.setSpeedRate(CQctfBBHq);
    CQAbSgOoF9d.setImageRateFromOriginal(CQlvUSYlv, CQlvUSYlv);
    CQAbSgOoF9d.setAutoLayerWorkAnimationAddSizeRate(CQlvUSYlv);
    sq_SetAttackBoundingBoxSizeRate(CQAbSgOoF9d, CQlvUSYlv, CQlvUSYlv, CQlvUSYlv);
    CQQIklJZeq.setCurrentAnimation(CQAbSgOoF9d);
	if(CQrLRwpqu1) return;
	local CQdhYmQh = "passiveobject/changqing_751675335_new/atpriest/animation/atheavysin/heavysin_ground_crack.ani";
	CreatePooledObjectAni_ATPriest(CQQIklJZeq,CQdhYmQh, 2, CQQIklJZeq.getXPos(), CQQIklJZeq.getYPos(), 0, CQQIklJZeq.getDirection()
	, false, CQlvUSYlv, CQlvUSYlv, false);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HEAVYSIN, po_setCustomData_HeavySin);



function po_onEndCurrentAni_HeavySin(CQb4VshMaPTQ)
{
	if(CQb4VshMaPTQ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQb4VshMaPTQ);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HEAVYSIN,po_onEndCurrentAni_HeavySin);


function po_onKeyFrameFlag_HeavySin(CQnbzvCj, CQp7JBJyhOnu)
{
	if(CQp7JBJyhOnu == 404 && CQnbzvCj.isMyControlObject())
		sq_SetMyShake(CQnbzvCj, 5, 240);
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HEAVYSIN,po_onKeyFrameFlag_HeavySin);


function po_onAttack_HeavySin(CQZ4nYRBEBg, CQf9k5uBcyN, CQPrMSKANTF, CQ9YuMoW)
{
	if(CQ9YuMoW || !CQf9k5uBcyN || !CQZ4nYRBEBg) return 0;
	if(!CQf9k5uBcyN.isObjectType(17) || !CQZ4nYRBEBg.getVar("hp").getBool(2)) return 0;
	local CQtRdjv8JJ = CQZ4nYRBEBg.getVar("addCount").getInt(0);	
	
	
	local CQB2Aw8Xfhwn = CQZ4nYRBEBg.getVar("addCount").getInt(1);
	local CQvKdOLIr = "character/atpriest/heavysin/ap_heavysin.nut";
	local CQDIA9pl3Mi = CNSquirrelAppendage.sq_AppendAppendage(CQf9k5uBcyN, CQZ4nYRBEBg, SKILL_HEAVYSIN, false, CQvKdOLIr, true);
	sq_HoldAndDelayDie(CQf9k5uBcyN, CQZ4nYRBEBg, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQDIA9pl3Mi);
	CQDIA9pl3Mi.getAppendageInfo().setValidTime(CQB2Aw8Xfhwn);
	
	if(CQtRdjv8JJ < 1 || CQZ4nYRBEBg.getVar("hp").getBool(1) || !CQZ4nYRBEBg.getVar("hp").getBool(0)) return 0;		
	CQZ4nYRBEBg.getVar("hp").setBool(1, true);
	local CQRWcbb5 = CQZ4nYRBEBg.getTopCharacter();
	CQRWcbb5 = sq_GetCNRDObjectToSQRCharacter(CQRWcbb5);
	if(!CQRWcbb5) return 0;
	
	local CQivXoBKPy = CQZ4nYRBEBg.getVar("addCount").getInt(2);
	local CQ1geKOQkBls = CQRWcbb5.getHpMax()*CQivXoBKPy/100.0;
	local CQU367wji = CNSquirrelAppendage.sq_AppendAppendage(CQRWcbb5, CQRWcbb5, SKILL_HEAVYSIN, false, CQvKdOLIr, true);
	CQU367wji.getAppendageInfo().setValidTime(600);
	local CQHLscjJ8WU = CQU367wji.sq_GetCNChangeHp("ThesevensinsHP");
	if(!CQHLscjJ8WU)
		CQHLscjJ8WU = CQU367wji.sq_AddCNChangeHp("ThesevensinsHP", CQRWcbb5, CQRWcbb5, 0, CQ1geKOQkBls.tofloat(), 600);
	
	local CQjOTuMp = CQRWcbb5.getMpMax()*CQivXoBKPy/100.0;
	CQRWcbb5.sq_SendSetMpPacket(CQRWcbb5.getMp() + CQjOTuMp.tointeger(), true, CQRWcbb5);
	
	return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HEAVYSIN,po_onAttack_HeavySin);
