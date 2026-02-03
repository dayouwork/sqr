
function checkExecutableSkill_IllusionBlade(CQAZ1YeV87UQ)
{
	if (!CQAZ1YeV87UQ) return false;
	local CQdPUikPqwNcvb = CQAZ1YeV87UQ.sq_IsUseSkill(SKILL_ILLUSIONBLADE);
	
	if (CQdPUikPqwNcvb)
	{
		CQAZ1YeV87UQ.sq_AddSetStatePacket(STATE_ILLUSIONBLADE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_IllusionBlade(CQyyMH1eFIW)
{
	if (!CQyyMH1eFIW) return false;
	return true;
}

function onSetState_IllusionBlade(CQNuu5S7x563b, CQbUfxrZaq, CQFkStTa1HhS, CQg6cFJTW3Doxf)
{
	if(!CQNuu5S7x563b) return;
	CQNuu5S7x563b.sq_StopMove();
	CQNuu5S7x563b.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ILLUSIONBLADE);
	ChangQingMagicSword(CQNuu5S7x563b, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_ILLUSIONBLADE]);
	CQNuu5S7x563b.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_IllusionBlade(CQoVC3i4LUc)
{
	if(!CQoVC3i4LUc) return;
	if(!CQoVC3i4LUc.isMyControlObject()) return;
	CQoVC3i4LUc.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_IllusionBlade(CQ2DrTYJnFXcd, CQmoCr8mAf)
{
	if (!CQ2DrTYJnFXcd) return false;
	local CQJqrALh6b24 = sq_GetSkillLevel(CQ2DrTYJnFXcd, SKILL_ILLUSIONBLADE);
	switch(CQmoCr8mAf)
	{
	case 1:
		if(CQ2DrTYJnFXcd.isMyControlObject())
		{
			local CQkl6MpHoSuX69 = CQ2DrTYJnFXcd.sq_GetIntData(SKILL_ILLUSIONBLADE, 1);
			if(sq_GetSkillLevel(CQ2DrTYJnFXcd, SKILL_BLUNTMASTERY) > 0)
				CQkl6MpHoSuX69 += CQ2DrTYJnFXcd.sq_GetLevelData(SKILL_BLUNTMASTERY, 2, sq_GetSkillLevel(CQ2DrTYJnFXcd, SKILL_BLUNTMASTERY))
			CQ2DrTYJnFXcd.sq_StartWrite();
			CQ2DrTYJnFXcd.sq_WriteDword(SKILL_ILLUSIONBLADE);
			CQ2DrTYJnFXcd.sq_WriteDword(0);
			CQ2DrTYJnFXcd.sq_WriteDword(CQ2DrTYJnFXcd.sq_GetLevelData(SKILL_ILLUSIONBLADE, 1, CQJqrALh6b24));	
			CQ2DrTYJnFXcd.sq_WriteDword(CQ2DrTYJnFXcd.getWeaponSubType());
			CQ2DrTYJnFXcd.sq_WriteDword(CQ2DrTYJnFXcd.sq_GetBonusRateWithPassive(SKILL_ILLUSIONBLADE, STATE_ILLUSIONBLADE, 0,1.0));
			CQ2DrTYJnFXcd.sq_WriteDword(CQ2DrTYJnFXcd.sq_GetBonusRateWithPassive(SKILL_ILLUSIONBLADE, STATE_ILLUSIONBLADE, 2,1.0));
			CQ2DrTYJnFXcd.sq_WriteDword(CQkl6MpHoSuX69);
			CQ2DrTYJnFXcd.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	}
	return true;
}

function onProcCon_IllusionBlade(CQa8sjgiV99)
{
	if(!CQa8sjgiV99) return;
	useDrawSwordSkillCount(CQa8sjgiV99, CQa8sjgiV99.getCurrentSkillIndex());	
}



function ChangQingATSwordmanFun1IllusionBlade(CQ5BTQBblcOp7, CQwFKOOMGP)
{
	local CQZpqBQSd7Hr = CQwFKOOMGP.readDword();
	if(CQZpqBQSd7Hr == 0)	
	{
		CQ5BTQBblcOp7.getVar().push_vector(CQwFKOOMGP.readDword());	
		CQ5BTQBblcOp7.getVar().push_vector(CQwFKOOMGP.readDword());	
		local CQ8Q2Rhtswbb3V = CQwFKOOMGP.readDword();
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5BTQBblcOp7, 34), CQ8Q2Rhtswbb3V);
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5BTQBblcOp7, 35), CQ8Q2Rhtswbb3V);
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5BTQBblcOp7, 36), CQ8Q2Rhtswbb3V);
		
		CQ5BTQBblcOp7.getVar().push_vector(CQwFKOOMGP.readDword());	
		CQ5BTQBblcOp7.getVar().push_vector(CQwFKOOMGP.readDword());	
		
		if(CQ5BTQBblcOp7.isMyControlObject())
			CQ5BTQBblcOp7.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else				
	{
		local CQWzmmNd2IBjB = CQwFKOOMGP.readDword();
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5BTQBblcOp7, 37), CQwFKOOMGP.readDword());
		sq_SetAddWeaponDamage(sq_GetCustomAttackInfo(CQ5BTQBblcOp7, 37), true);
		sq_SetCurrentAttackInfoFromCustomIndex(CQ5BTQBblcOp7, 37);
		
		sq_ChangeDrawLayer(CQ5BTQBblcOp7, 2);
		local CQV92stVv5 = CQ5BTQBblcOp7.getCustomAnimation(46);
		local CQYNoXxOZq5B = CQwFKOOMGP.readDword() / 100.0;
		CQV92stVv5.setImageRateFromOriginal(CQYNoXxOZq5B, CQYNoXxOZq5B);
		CQV92stVv5.setAutoLayerWorkAnimationAddSizeRate(CQYNoXxOZq5B);
		sq_SetAttackBoundingBoxSizeRate(CQV92stVv5, CQYNoXxOZq5B, CQYNoXxOZq5B, CQYNoXxOZq5B);
		CQ5BTQBblcOp7.setCurrentAnimation(CQV92stVv5);
		sq_AddDrawOnlyAniFromParent(CQ5BTQBblcOp7, "passiveobject/changqing_751675335_new/atswordman/animation/atillusionblade/bluntmasterysub/illusionbladedust.ani", 0 ,0 ,0);
	}
	
}


function ChangQingATSwordmanFun2IllusionBlade(CQSGgd5xjHpGXb, CQfJDbH7u3g, CQusvpuL7USrC)
{
	local CQMrBLcwqF = CQSGgd5xjHpGXb.getVar().get_vector(1);
	switch(CQfJDbH7u3g)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQSGgd5xjHpGXb, 41);
		CQSGgd5xjHpGXb.sq_SetMoveParticle( "particle/illusionblade.ptl", 0.0, 0.0);
		sq_SetSpeedToMoveParticle(CQSGgd5xjHpGXb, 0, 700);
		break;
	case 11:
		CQSGgd5xjHpGXb.sq_RemoveMoveParticle();
		setCurrentAnimationFromCutomIndex(CQSGgd5xjHpGXb, CQMrBLcwqF == 2 ? 44:42);
		sq_Rewind(CQSGgd5xjHpGXb.getCurrentAnimation());
		sq_SetCurrentAttackInfoFromCustomIndex(CQSGgd5xjHpGXb, CQMrBLcwqF == 2 ? 36:34);
		break;
	case 12:
		setCurrentAnimationFromCutomIndex(CQSGgd5xjHpGXb, CQMrBLcwqF == 2 ? 44:43);
		sq_Rewind(CQSGgd5xjHpGXb.getCurrentAnimation());
		sq_SetCurrentAttackInfoFromCustomIndex(CQSGgd5xjHpGXb, CQMrBLcwqF == 2 ? 36:35);
		break;
	case 13:
		setCurrentAnimationFromCutomIndex(CQSGgd5xjHpGXb, 44);
		sq_SetCurrentAttackInfoFromCustomIndex(CQSGgd5xjHpGXb, 36);
		sq_Rewind(CQSGgd5xjHpGXb.getCurrentAnimation());
		break;
	}
}


function ChangQingATSwordmanFun3IllusionBlade(CQnYv7XTDfLj)
{
	local CQUwPFDewTRW8 = CQnYv7XTDfLj.getState();
	if(!CQnYv7XTDfLj.isMyControlObject()) return;
	switch(CQUwPFDewTRW8)
	{
	case 11:
	case 12:
		local CQEhqbWJrfGt = CQnYv7XTDfLj.getVar().get_vector(0) - 1;
		CQnYv7XTDfLj.getVar().set_vector(0, CQEhqbWJrfGt);
		if(CQEhqbWJrfGt <= 1)
			CQnYv7XTDfLj.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
		else
			CQnYv7XTDfLj.addSetStatePacket(CQUwPFDewTRW8 == 11 ? 12:11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 10:
		CQnYv7XTDfLj.addSetStatePacket(CQUwPFDewTRW8 + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		sq_SendDestroyPacketPassiveObject(CQnYv7XTDfLj);
		break;
	}
}


function ChangQingATSwordmanFun6IllusionBlade(CQXd1D4hBh, CQRjKrqhpJn, CQAoURP1lWn, CQdq1mwooXBqf)
{
	if(!CQXd1D4hBh || CQdq1mwooXBqf)	return false;
	local CQyluajnBz = CQXd1D4hBh.getState();
	switch(CQyluajnBz)
	{
	case 10:
		if(!CQXd1D4hBh.isMyControlObject()) return;
		CQXd1D4hBh.addSetStatePacket(CQyluajnBz + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return 0;
}


function ChangQingATSwordmanFun5IllusionBlade(CQN8fXMfws6Y, CQbBSdADHLEg74)
{
	local CQFFYbxyfkg = CQN8fXMfws6Y.getState();
	if(CQFFYbxyfkg != 10 && CQN8fXMfws6Y.isMyControlObject() && CQN8fXMfws6Y.getVar().get_vector(1) == 2)
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_ILLUSIONBLADE);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(CQN8fXMfws6Y.getVar().get_vector(1));
		sq_BinaryWriteDword(CQN8fXMfws6Y.getVar().get_vector(2));
		sq_BinaryWriteDword(CQN8fXMfws6Y.getVar().get_vector(3));
		sq_SendCreatePassiveObjectPacket(CQN8fXMfws6Y, 24381, 0, 0, 0, 0, CQN8fXMfws6Y.getDirection());	
	}
	return true;
}
