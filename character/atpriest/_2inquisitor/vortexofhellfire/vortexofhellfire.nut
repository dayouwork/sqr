
function checkExecutableSkill_VortexOfHellFire(CQE6QXtTv1n)
{
	if (!CQE6QXtTv1n) return false;
	local CQ4C4xz4 = CQE6QXtTv1n.sq_IsUseSkill(SKILL_VORTEXOFHELLFIRE);
	
	if (CQ4C4xz4)
	{
		CQE6QXtTv1n.sq_IntVectClear();
		CQE6QXtTv1n.sq_IntVectPush(0);
		CQE6QXtTv1n.sq_AddSetStatePacket(STATE_VORTEXOFHELLFIRE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_VortexOfHellFire(CQQDpy4Eju)
{
	if (!CQQDpy4Eju) return false;
	return true;
}

function onAfterAttack_VortexOfHellFire(CQLohGpmuB6T,CQTqp3bh,CQslhl9Hqt,CQ68GWZiFCDJ)
{
	if(!CQLohGpmuB6T || CQ68GWZiFCDJ) return;
	if(!CQTqp3bh.isObjectType(17))  return;
	local CQeBbSEbx = CQLohGpmuB6T.getSkillSubState();
	local CQXFN1nMaIZ = CQTqp3bh.getSendState();
	if((CQXFN1nMaIZ == 4 || CQXFN1nMaIZ == 3) && sq_IsHoldable(CQLohGpmuB6T,CQTqp3bh)
	        && sq_IsGrabable(CQLohGpmuB6T,CQTqp3bh) && !sq_IsFixture(CQTqp3bh)
	        && CQTqp3bh.getState() != STATE_HOLD && CQeBbSEbx == 1)
	{
		local CQxpykMS = "character/atpriest/_2inquisitor/vortexofhellfire/ap_vortexofhellfire.nut";
		local CQtQdwAtWT = CNSquirrelAppendage.sq_AppendAppendage(CQTqp3bh, CQLohGpmuB6T, SKILL_VORTEXOFHELLFIRE, false, CQxpykMS, true);
		if(!CQtQdwAtWT) return;
		CQtQdwAtWT.getAppendageInfo().setValidTime(5500);
		sq_MoveToAppendageForce(CQTqp3bh, CQLohGpmuB6T, CQLohGpmuB6T, 90, 0, CQTqp3bh.getZPos(), 60, true, CQtQdwAtWT);
	}
	return;
}

function onAttack_VortexOfHellFire(CQs1KDoY6ur1, CQhifWPA6W, CQDNPg1W, CQRGxqSx5o)
{
	if(!CQs1KDoY6ur1 || CQRGxqSx5o)	return false;
	if(!IsOnHolyFlame(CQs1KDoY6ur1)) 	return false;
	local CQiEXsc6iMHA = CQs1KDoY6ur1.getSkillSubState();
	local CQ1awC6IV = CQs1KDoY6ur1.sq_GetBonusRateWithPassive(SKILL_VORTEXOFHELLFIRE, STATE_VORTEXOFHELLFIRE, CQiEXsc6iMHA - 1,1.0);
	Attack_HolyFlameAdd(CQs1KDoY6ur1, CQhifWPA6W, CQDNPg1W, CQRGxqSx5o, CQ1awC6IV);		
	return true;
}

function onEndCurrentAni_VortexOfHellFire(CQUr5fJwluV)
{
	if(!CQUr5fJwluV) return;
	if(!CQUr5fJwluV.isMyControlObject()) return;
	local CQHYaniT = CQUr5fJwluV.getSkillSubState();
	switch(CQHYaniT)
	{
	case 2:
		CQUr5fJwluV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		local CQjRkEvKdc = sq_GetIntData(CQUr5fJwluV, SKILL_VORTEXOFHELLFIRE, 14)/100.0;
		local CQE2aL8Estp3 = CQUr5fJwluV.getVar("aniSpeedRate").getFloat(0);	
		local CQ4Kj8Im2 = CQUr5fJwluV.getVar("VortexOfHellFire").get_vector(0);	
		if(sq_GetIntData(CQUr5fJwluV, SKILL_VORTEXOFHELLFIRE, 16) != 0 && CQ4Kj8Im2 <= (8 + sq_GetIntData(CQUr5fJwluV, SKILL_VORTEXOFHELLFIRE, 17)) && IsOnHolyFlame(CQUr5fJwluV))
		{
			CQUr5fJwluV.sq_StartWrite();
			CQUr5fJwluV.sq_WriteDword(SKILL_VORTEXOFHELLFIRE);
			CQUr5fJwluV.sq_WriteDword(CQUr5fJwluV.sq_GetBonusRateWithPassive(SKILL_VORTEXOFHELLFIRE, STATE_VORTEXOFHELLFIRE, 0,1.0));
			CQUr5fJwluV.sq_WriteDword(CQUr5fJwluV.sq_GetBonusRateWithPassive(SKILL_VORTEXOFHELLFIRE, STATE_VORTEXOFHELLFIRE, 1,1.0));
			CQUr5fJwluV.sq_WriteDword(CQ4Kj8Im2);
			CQUr5fJwluV.sq_WriteFloat(CQjRkEvKdc);
			CQUr5fJwluV.sq_WriteFloat(CQE2aL8Estp3);
			CQUr5fJwluV.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
			
			CQUr5fJwluV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		}
		else
		{
			CQUr5fJwluV.sq_IntVectClear();
			CQUr5fJwluV.sq_IntVectPush(CQ4Kj8Im2 > 0 ? 1:2);
			CQUr5fJwluV.sq_AddSetStatePacket(STATE_VORTEXOFHELLFIRE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	default:
		CQUr5fJwluV.sq_IntVectClear();
		CQUr5fJwluV.sq_IntVectPush(CQHYaniT + 1);
		CQUr5fJwluV.sq_AddSetStatePacket(STATE_VORTEXOFHELLFIRE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_VortexOfHellFire(CQQIHvq2YzA, CQLWUigG, CQlv1JBihZ)
{
	if(!CQQIHvq2YzA) return;
	if(CQLWUigG != SKILL_VORTEXOFHELLFIRE) return;
	local CQIgi6ORyTmx = CQlv1JBihZ.readDword();
	local CQ73fxQN6 = CQQIHvq2YzA.getVar("VortexOfHellFire").get_vector(0);	
	local CQrLSy3um3y = CQQIHvq2YzA.getVar("VortexOfHellFire").get_vector(2);	
	
	if(CQrLSy3um3y > 0)
	{
		CQQIHvq2YzA.getVar("VortexOfHellFire").set_vector(0, CQ73fxQN6 + 1);
		CQQIHvq2YzA.getVar("VortexOfHellFire").set_vector(2, CQrLSy3um3y - 1);
	}
	CQQIHvq2YzA.getVar("VortexOfHellFire").set_vector(1, CQIgi6ORyTmx >= 200 ? 200:CQIgi6ORyTmx);
	
}

function onKeyFrameFlag_VortexOfHellFire(CQCOfGFv, CQctS3y9zo)
{
	if (!CQCOfGFv) return false;
	local CQybYlxAE = sq_GetSkillLevel(CQCOfGFv, SKILL_VORTEXOFHELLFIRE);
	local CQNjCr5WfbG = CQCOfGFv.getSkillSubState();
	local CQb5rSHz = sq_GetIntData(CQCOfGFv, SKILL_VORTEXOFHELLFIRE, 14)/100.0;
	local CQFX71nXKB = CQCOfGFv.getVar("speedrate").getFloat(0);	
	switch(CQNjCr5WfbG)
	{
	case 0:
		switch(CQctS3y9zo)
		{
		case 403:	
			if(CQCOfGFv.isMyControlObject())
				sq_SetMyShake(CQCOfGFv, 3, 80);
			break;
		}
		return true;
	case 1:
		switch(CQctS3y9zo)
		{
		case 400:	
			break;
		case 401:	
			if(!IsOnHolyFlame(CQCOfGFv)) return true;
			local CQgCIjdIvcwh = sq_AddDrawOnlyAniFromParent(CQCOfGFv, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopfireb_01.ani", 0 ,0 ,0);
			setObjectAnimationSizeSpeed(CQgCIjdIvcwh, CQFX71nXKB, CQb5rSHz);
			CQgCIjdIvcwh = sq_AddDrawOnlyAniFromParent(CQCOfGFv, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopsmokeb_01.ani", 0 , -1,0);
			setObjectAnimationSizeSpeed(CQgCIjdIvcwh, CQFX71nXKB, CQb5rSHz);
			break;
		case 402:	
			if(!IsOnHolyFlame(CQCOfGFv)) return true;
			local CQFX71nXKB = CQCOfGFv.getVar("speedrate").getFloat(0);	
			local CQgCIjdIvcwh = sq_AddDrawOnlyAniFromParent(CQCOfGFv, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopfirec_01.ani", 0 ,0 ,0);
			setObjectAnimationSizeSpeed(CQgCIjdIvcwh, CQFX71nXKB, CQb5rSHz);
			CQgCIjdIvcwh = sq_AddDrawOnlyAniFromParent(CQCOfGFv, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopsmokec_01.ani", 0 , -1,0);
			setObjectAnimationSizeSpeed(CQgCIjdIvcwh, CQFX71nXKB, CQb5rSHz);
			break;
		case 403:	
			if(!IsOnHolyFlame(CQCOfGFv)) return true;
			local CQFX71nXKB = CQCOfGFv.getVar("speedrate").getFloat(0);	
			local CQgCIjdIvcwh = sq_AddDrawOnlyAniFromParent(CQCOfGFv, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopfired_01.ani", 0 ,0 ,0);
			setObjectAnimationSizeSpeed(CQgCIjdIvcwh, CQFX71nXKB, CQb5rSHz);
			CQgCIjdIvcwh = sq_AddDrawOnlyAniFromParent(CQCOfGFv, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopsmoked_01.ani", 0 , -1,0);
			setObjectAnimationSizeSpeed(CQgCIjdIvcwh, CQFX71nXKB, CQb5rSHz);
			break;
		}
		return true;
	case 2:
		switch(CQctS3y9zo)
		{
		case 400:	
			break;
		case 401:	
			if(CQCOfGFv.isMyControlObject())
				sq_SetMyShake(CQCOfGFv, 8, 200);
			break;
		case 402:	
			break;
		case 406:	
			break;
		}
		return true;
	}
	return true;
}

function onProcCon_VortexOfHellFire(CQk7qqSjq5lr)
{
	if(!CQk7qqSjq5lr) return;
	local CQaV2sr2F = CQk7qqSjq5lr.getSkillSubState();
	if(CQk7qqSjq5lr.getZPos() == 0)
		onForceUse_HolyFlame(CQk7qqSjq5lr);
	if(CQaV2sr2F == 1)
	{
		sq_SetKeyxEnable(CQk7qqSjq5lr, E_JUMP_COMMAND, true);
		if(sq_IsEnterCommand(CQk7qqSjq5lr, E_JUMP_COMMAND))
		{
			CQk7qqSjq5lr.sq_IntVectClear();
			CQk7qqSjq5lr.sq_IntVectPush(2);
			CQk7qqSjq5lr.sq_AddSetStatePacket(STATE_VORTEXOFHELLFIRE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		
		CQk7qqSjq5lr.setSkillCommandEnable(SKILL_VORTEXOFHELLFIRE, true);
        local CQ5DoCTG9EU = CQk7qqSjq5lr.sq_IsEnterSkill(SKILL_VORTEXOFHELLFIRE);
        sq_SetKeyxEnable(CQk7qqSjq5lr, E_ATTACK_COMMAND, true);
		local CQwogd2n = CQk7qqSjq5lr.getVar("VortexOfHellFire").get_vector(1);	
		
        if(CQ5DoCTG9EU != -1 || sq_IsEnterCommand(CQk7qqSjq5lr, E_ATTACK_COMMAND))
        {
            if(IsInterval(CQk7qqSjq5lr, 50))
            {
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(CQwogd2n + 10);
				sq_SendChangeSkillEffectPacket(CQk7qqSjq5lr, SKILL_VORTEXOFHELLFIRE);
            }
        }
	}
	
}


function po_setCustomData_VortexOfHellFire(CQZqonDR1j, CQzlgEWFYo6F)
{
    sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQZqonDR1j, 123), CQzlgEWFYo6F.readDword());
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQZqonDR1j, 124), CQzlgEWFYo6F.readDword());
	
	CQZqonDR1j.getVar().push_vector(CQzlgEWFYo6F.readDword() + 1);		
	CQZqonDR1j.getVar("info").setFloat(0, CQzlgEWFYo6F.readFloat());	
	CQZqonDR1j.getVar("info").setFloat(1, CQzlgEWFYo6F.readFloat());	

	if(CQZqonDR1j.isMyControlObject())
	{
		local CQO9DL7yL = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQO9DL7yL);
		sq_IntVectorPush(CQO9DL7yL, 1);
		CQZqonDR1j.addSetStatePacket(10, CQO9DL7yL, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_VORTEXOFHELLFIRE, po_setCustomData_VortexOfHellFire);


function po_onEndCurrentAni_VortexOfHellFire(CQ7Nv8KYgvh)
{
    local CQrGBvoBtuDt = CQ7Nv8KYgvh.getState();
    switch(CQrGBvoBtuDt)
    {
    case 10:
        if(!CQ7Nv8KYgvh.isMyControlObject())  break;
		local CQCEtivP5 = CQ7Nv8KYgvh.getVar().get_vector(0);
		if(CQCEtivP5 == 0)
			CQ7Nv8KYgvh.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		else
		{
			local CQcw9J9rUcX = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQcw9J9rUcX);
			sq_IntVectorPush(CQcw9J9rUcX, 0);
			CQ7Nv8KYgvh.addSetStatePacket(10, CQcw9J9rUcX, STATE_PRIORITY_AUTO, false, "");
		}
        break;
    default:
        if(CQ7Nv8KYgvh.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQ7Nv8KYgvh);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_VORTEXOFHELLFIRE, po_onEndCurrentAni_VortexOfHellFire);


function po_onKeyFrameFlag_VortexOfHellFire(CQyxO5Z8VO, CQNc8xQXlC2M)
{
	if(!CQyxO5Z8VO) return false;
	local CQbfOyhsp = CQyxO5Z8VO.getVar("info").getFloat(0);
	local CQF1zFNldsd = 100.0
	local CQgJL3P5 = CQyxO5Z8VO.getState();
	switch(CQgJL3P5)
	{
	case 10:
		switch(CQNc8xQXlC2M)
		{
		case 1:	
			local CQosQlwJJT = sq_AddDrawOnlyAniFromParent(CQyxO5Z8VO, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopfireb_01.ani", 0 ,0 ,0);
			setObjectAnimationSizeSpeed(CQosQlwJJT, CQF1zFNldsd, CQbfOyhsp);
			CQosQlwJJT = sq_AddDrawOnlyAniFromParent(CQyxO5Z8VO, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopsmokeb_01.ani", 0 , -1,0);
			setObjectAnimationSizeSpeed(CQosQlwJJT, CQF1zFNldsd, CQbfOyhsp);
			break;
		case 2:	
			local CQosQlwJJT = sq_AddDrawOnlyAniFromParent(CQyxO5Z8VO, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopfirec_01.ani", 0 ,0 ,0);
			setObjectAnimationSizeSpeed(CQosQlwJJT, CQF1zFNldsd, CQbfOyhsp);
			CQosQlwJJT = sq_AddDrawOnlyAniFromParent(CQyxO5Z8VO, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopsmokec_01.ani", 0 , -1,0);
			setObjectAnimationSizeSpeed(CQosQlwJJT, CQF1zFNldsd, CQbfOyhsp);
			break;
		case 3:	
			local CQosQlwJJT = sq_AddDrawOnlyAniFromParent(CQyxO5Z8VO, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopfired_01.ani", 0 ,0 ,0);
			setObjectAnimationSizeSpeed(CQosQlwJJT, CQF1zFNldsd, CQbfOyhsp);
			CQosQlwJJT = sq_AddDrawOnlyAniFromParent(CQyxO5Z8VO, "character/priest/effect/animation/atvortexofhellfire/loopfire/vortexofhellfireloopsmoked_01.ani", 0 , -1,0);
			setObjectAnimationSizeSpeed(CQosQlwJJT, CQF1zFNldsd, CQbfOyhsp);
			break;
		}
		break;
	case 11:
		print(CQNc8xQXlC2M)
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_VORTEXOFHELLFIRE,po_onKeyFrameFlag_VortexOfHellFire);
