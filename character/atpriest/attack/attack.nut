

function onAfterSetState_ATPriestJump(CQR1npuccofg, CQiJMKc7s, CQ1sy76Oggl, CQUWdYJe)
{
	if(!CQR1npuccofg) return;
	local CQHvAuilZB = CQR1npuccofg.sq_GetVectorData(CQ1sy76Oggl, 1);
	CQR1npuccofg.setSkillSubState(CQHvAuilZB);
}

function onProcCon_ATPriestJump(CQjgdHvLUdNw)
{
	if(!CQjgdHvLUdNw) return;
	if(sq_GetSkillLevel(CQjgdHvLUdNw, SKILL_WILLOFINQUISITOR) > 0 && CQjgdHvLUdNw.getSkillSubState() == 1)
	{
		sq_SetKeyxEnable(CQjgdHvLUdNw, E_ATTACK_COMMAND, true);
		if(sq_IsEnterCommand(CQjgdHvLUdNw, E_ATTACK_COMMAND))
			CQjgdHvLUdNw.sq_AddSetStatePacket(7, STATE_PRIORITY_IGNORE_FORCE, false);
	
		local CQE3A4VaS = sq_GetSkill(CQjgdHvLUdNw, SKILL_ESSENCEOFPHLEGE);
		if(CQE3A4VaS && !CQE3A4VaS.isInCoolTime())
		{
			CQjgdHvLUdNw.setSkillCommandEnable(SKILL_ESSENCEOFPHLEGE, true);
			if(CQjgdHvLUdNw.sq_IsEnterSkill(SKILL_ESSENCEOFPHLEGE) != -1)
			{
				local CQ4LxzIq7C6 = CQjgdHvLUdNw.sq_IsUseSkill(SKILL_ESSENCEOFPHLEGE);
				if(CQ4LxzIq7C6)
				{
					CQjgdHvLUdNw.sq_IntVectClear();
					CQjgdHvLUdNw.sq_IntVectPush(1);
					CQjgdHvLUdNw.sq_AddSetStatePacket(STATE_ESSENCEOFPHLEGE, STATE_PRIORITY_IGNORE_FORCE, true);
				}
			}
		}
		CQE3A4VaS = sq_GetSkill(CQjgdHvLUdNw, SKILL_PATROLBOMB);
		if(CQE3A4VaS && !CQE3A4VaS.isInCoolTime())
		{
			CQjgdHvLUdNw.setSkillCommandEnable(SKILL_PATROLBOMB, true);
			if(CQjgdHvLUdNw.sq_IsEnterSkill(SKILL_PATROLBOMB) != -1)
			{
				local CQ4LxzIq7C6 = CQjgdHvLUdNw.sq_IsUseSkill(SKILL_PATROLBOMB);
				if(CQ4LxzIq7C6)
				{
					CQjgdHvLUdNw.sq_IntVectClear();
					CQjgdHvLUdNw.sq_IntVectPush(0);
					CQjgdHvLUdNw.sq_AddSetStatePacket(STATE_PATROLBOMB, STATE_PRIORITY_IGNORE_FORCE, true);
				}
			}
		}
	}
}


function onAfterSetState_ATPriestAttack(CQLteDgHBe, CQlb62BozZDB, CQIhsTOgH, CQC4kelMfEZ)
{
	if(!CQLteDgHBe) return;
	local CQcZaA3iIK = CQLteDgHBe.sq_GetVectorData(CQIhsTOgH, 0);
	CQLteDgHBe.setSkillSubState(CQcZaA3iIK);
	
	local CQAPkMFb3j2b = sq_GetSkillLevel(CQLteDgHBe, SKILL_CRUSADE);
	local CQdyJhydb = sq_GetSkillLevel(CQLteDgHBe, SKILL_WILLOFINQUISITOR);
	if(CQAPkMFb3j2b)
	{
		CQLteDgHBe.sq_SetCurrentAttackInfo(ATK_CRUSADEATTACK1 + CQcZaA3iIK);
		local CQynmQxSXM9 = CQLteDgHBe.sq_GetPowerWithPassive(SKILL_CRUSADE, 8, CQcZaA3iIK,-1, 1.0);
		CQLteDgHBe.sq_SetCurrentAttackPower(CQynmQxSXM9);
	}
	else if(CQdyJhydb > 0 && IsOnHolyFlame(CQLteDgHBe))
	{
		local CQNm1I5t = "atanimation/holyflameweaponeffect/inquisitor_attack" + (CQcZaA3iIK + 1).tostring() + ".ani";
		CQLteDgHBe.sq_AddStateLayerAnimation(4,CQLteDgHBe.sq_CreateCNRDAnimation(CQNm1I5t), 0, 0);
		sq_GetCurrentAttackInfo(CQLteDgHBe).setElement(ENUM_ELEMENT_LIGHT);
	}
	else if(sq_GetSkillLevel(CQLteDgHBe, SKILL_BODYPRESSEDSIN) > 0 && !IsOnDepravitySevenSins(CQLteDgHBe) && CQcZaA3iIK == 1)
	{
		local CQbTiVExiu = "character/priest/effect/animation/atmistressattack/mistress_spark.ani";
		sq_AddDrawOnlyAniFromParent(CQLteDgHBe,CQbTiVExiu, 0 ,0 ,0);
	}
}

function onSetState_ATPriestAttack(CQF7RRnC8BHs, CQgVDUdOq, CQoDfaXwNtV, CQ2oSXa6)
{
	if(!CQF7RRnC8BHs) return;
	local CQmqY9ULaz = CQF7RRnC8BHs.sq_GetVectorData(CQoDfaXwNtV, 0);
	local CQJlVbMERep9 = CQF7RRnC8BHs.sq_GetVectorData(CQoDfaXwNtV, 1);

	local CQk8WpSkW = sq_GetSkillLevel(CQF7RRnC8BHs, SKILL_ROSARYSHOOTING);
	if(CQk8WpSkW > 0)	
	{
		switch(CQmqY9ULaz)
		{
		case SKILL_ROSARYSHOOTING:	
			switch(CQJlVbMERep9)
			{
			case 0:	
				CQF7RRnC8BHs.setAttackXVelocity(0);
				CQF7RRnC8BHs.setAttackXAccel(0);
				CQF7RRnC8BHs.setAttackXVelocityFast(0);
				CQF7RRnC8BHs.setAttackXAccelFast(0);
				CQF7RRnC8BHs.sq_SetCurrentAnimation(ANI_6_ROSARYSHOOTING_STAND);
				sq_GetCurrentAnimation(CQF7RRnC8BHs).setFrameDelay(1, 100, true);
				CQF7RRnC8BHs.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
				local CQaB7Kr3LTS = CQF7RRnC8BHs.sq_GetDelaySum();
				CQF7RRnC8BHs.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
				local CQ5FI7TE = CQF7RRnC8BHs.sq_GetDelaySum();
				local CQwplc2UAJ = CQaB7Kr3LTS.tofloat()/CQ5FI7TE.tofloat();
				CQF7RRnC8BHs.getVar("RosaryShootSpeed").setFloat(0, CQwplc2UAJ);
				CQF7RRnC8BHs.getVar("RosaryShootCount").setInt(0, 6);			
				if(CQF7RRnC8BHs.isMyControlObject())
					CQF7RRnC8BHs.getVar("setStand").setBool(0, false);
				break;
			}
			break;
		default:
			CQF7RRnC8BHs.setAttackXVelocity(250);
			CQF7RRnC8BHs.setAttackXAccel(-1000);
			CQF7RRnC8BHs.setAttackXVelocityFast(400);
			CQF7RRnC8BHs.setAttackXAccelFast(-1000);
			break;
		}
	}
}

function onEndCurrentAni_ATPriestAttack(CQZQIuDg6jmm)
{
	if(!CQZQIuDg6jmm) return;
	if(!CQZQIuDg6jmm.isMyControlObject()) return;
	local CQzzlHYGo = CQZQIuDg6jmm.getCurrentSkillIndex();
	switch(CQzzlHYGo)
	{
	case SKILL_ROSARYSHOOTING:
		if(CQZQIuDg6jmm.getZPos() > 1)
		{
			CQZQIuDg6jmm.sq_IntVectClear();
			CQZQIuDg6jmm.sq_IntVectPush(1);
			CQZQIuDg6jmm.sq_IntVectPush(0);
			CQZQIuDg6jmm.sq_IntVectPush(0);
			CQZQIuDg6jmm.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQZQIuDg6jmm.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onProcCon_ATPriestAttack(CQOdK47uBMy)
{
	if(!CQOdK47uBMy) return;
	local CQCMqzKvQR = CQOdK47uBMy.getCurrentSkillIndex();
	switch(CQCMqzKvQR)
	{
	case SKILL_ROSARYSHOOTING:
		local CQcH3toNGus = CQOdK47uBMy.isDownSkillLastKey();
		local CQAapDvA = CQOdK47uBMy.getVar("RosaryShootSpeed").getFloat(0);
		local CQdsh29Wsc = 100 + (200.0/CQAapDvA).tointeger();
		if(!CQcH3toNGus && !CQOdK47uBMy.getVar("setStand").getBool(0))
		{
			CQOdK47uBMy.setTimeEvent(1, CQdsh29Wsc, 1, false);
			CQOdK47uBMy.getVar("setStand").setBool(0, true);
		}
		
		CQOdK47uBMy.setSkillCommandEnable(SKILL_ROSARYSHOOTING, true);		
		local CQyrFkO92Wvm = CQOdK47uBMy.sq_IsEnterSkill(SKILL_ROSARYSHOOTING);
		if(CQyrFkO92Wvm != -1 && CQOdK47uBMy.isExistTimeEvent(1))
		{
			local CQNYgeQCv = CQOdK47uBMy.getVar("RosaryPassive").get_obj_vector(0);
			CQNYgeQCv = sq_GetCNRDObjectToCollisionObject(CQNYgeQCv);
			if(!CQNYgeQCv) break;
			for(local CQbRFAhIZzw = 0; CQbRFAhIZzw < 6; CQbRFAhIZzw++)
			{
				local CQF2bNNz = CQNYgeQCv.getVar("rosaryPool").get_obj_vector(CQbRFAhIZzw);
				if(CQF2bNNz)
				{
					CQOdK47uBMy.stopTimeEvent(1);
					CQOdK47uBMy.setTimeEvent(1, CQdsh29Wsc, 1, false);
					break;
				}
			}
		}
		break;
	}
}


function onTimeEvent_ATPriestAttack(CQgKBhP6SL, CQoItQws7TfX, CQ2W9I4Qq)
{
	if(!CQgKBhP6SL) return false;
	local CQmvPVGkB2l = CQgKBhP6SL.getCurrentSkillIndex();
	if(CQmvPVGkB2l == SKILL_ROSARYSHOOTING)	
	{
		if(CQoItQws7TfX == 0)
		{
			sq_GetCurrentAnimation(CQgKBhP6SL).setCurrentFrameWithChildLayer(2);
			CQgKBhP6SL.sq_PlaySound("R_PW_ROSARY_SHOOTING");
		}
		else if(CQoItQws7TfX == 1)
		{
			if(CQgKBhP6SL.isMyControlObject())
				CQgKBhP6SL.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		}
	}
	return false;
}

function onEndState_ATPriestAttack(CQJg9RuJ, CQk4OUcpEo)
{
	if(!CQJg9RuJ) return;
	local CQaZza6UfMNR = CQJg9RuJ.getCurrentSkillIndex();
	if(CQaZza6UfMNR == SKILL_ROSARYSHOOTING && CQk4OUcpEo != 8)	
	{
		if(CQJg9RuJ.isMyControlObject())	
		{
			local CQ5PZZJ1r = CQJg9RuJ.getVar("RosaryPassive").get_obj_vector(0);
			CQ5PZZJ1r = sq_GetCNRDObjectToCollisionObject(CQ5PZZJ1r);
			for(local CQwyw9UFKu7 = 0; CQwyw9UFKu7 < 6; CQwyw9UFKu7++)
			{
				local CQZn5bfu = CQ5PZZJ1r.getVar("rosaryPool").get_obj_vector(CQwyw9UFKu7);
				if(!CQZn5bfu)
				{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(0);
					sq_BinaryWriteDword(CQwyw9UFKu7);
					sq_SendChangeSkillEffectPacket(CQ5PZZJ1r, 0);
				}
			}
		}
	}
}

function onKeyFrameFlag_ATPriestAttack(CQzjEoCRPc, CQW5j3sBkWDw)
{
	if (!CQzjEoCRPc) return false;
	local CQVXElmAiCc = CQzjEoCRPc.getSkillSubState();
	local CQYCjrRY = CQzjEoCRPc.getCurrentSkillIndex();
	if(CQYCjrRY == SKILL_ROSARYSHOOTING)
	{
		if(!CQW5j3sBkWDw == 402) return true;
		local CQQl8GZcsinC = CQzjEoCRPc.getVar("RosaryShootCount").getInt(0);		
		local CQ24ky1OsyS = CQzjEoCRPc.getVar("RosaryShootSpeed").getFloat(0);
		local CQumMjlr9 = (200.0/CQ24ky1OsyS).tointeger();
		if(CQQl8GZcsinC < 1)
		{
			CQumMjlr9 = (500.0/CQ24ky1OsyS).tointeger();
			CQzjEoCRPc.setTimeEvent(1, CQumMjlr9, 1, false);	
			return true;
		}
		CQzjEoCRPc.setTimeEvent(0, CQumMjlr9, 1, false);	
		CQzjEoCRPc.getVar("RosaryShootCount").setInt(0, CQQl8GZcsinC - 1);
		
		if(CQzjEoCRPc.isMyControlObject())	
		{
			local CQMTuw3laEd = CQzjEoCRPc.getVar("RosaryPassive").get_obj_vector(0);
			CQMTuw3laEd = sq_GetCNRDObjectToCollisionObject(CQMTuw3laEd);
			if(CQMTuw3laEd)
			{
				local CQn7fOFZ = sq_GetGlobalIntVector();
				sq_IntVectorClear(CQn7fOFZ);
				sq_IntVectorPush(CQn7fOFZ, CQzjEoCRPc.getZPos());
				sq_IntVectorPush(CQn7fOFZ, 6 - CQQl8GZcsinC);
				sq_IntVectorPush(CQn7fOFZ, (CQ24ky1OsyS*100.0).tointeger());
				CQMTuw3laEd.addSetStatePacket(11, CQn7fOFZ, STATE_PRIORITY_AUTO, false, "");
			}
		}
	}
	switch(CQW5j3sBkWDw)
	{
	case 402:
		if(CQVXElmAiCc == 2)
			CQzjEoCRPc.sq_PlaySound("R_AXE_01");
		if(CQVXElmAiCc == 0 && CQzjEoCRPc.isMyControlObject() && IsOnHolyFlame(CQzjEoCRPc))	
		{
			CQzjEoCRPc.sq_StartWrite();
			CQzjEoCRPc.sq_WriteDword(SKILL_HOLYFLAME);
			CQzjEoCRPc.sq_WriteDword(8);
			CQzjEoCRPc.sq_WriteDword(CQVXElmAiCc);
			CQzjEoCRPc.sq_WriteDword(sq_GetCurrentAttackBonusRate(CQzjEoCRPc));
			CQzjEoCRPc.sq_SendCreatePassiveObjectPacket(24382, 0, -1, 0, 0);
		}
		return true;
	case 403:	
		if(CQzjEoCRPc.isMyControlObject() && IsOnHolyFlame(CQzjEoCRPc))	
		{
			CQzjEoCRPc.sq_StartWrite();
			CQzjEoCRPc.sq_WriteDword(SKILL_HOLYFLAME);
			CQzjEoCRPc.sq_WriteDword(8);
			CQzjEoCRPc.sq_WriteDword(CQVXElmAiCc);
			CQzjEoCRPc.sq_WriteDword(sq_GetCurrentAttackBonusRate(CQzjEoCRPc));
			CQzjEoCRPc.sq_SendCreatePassiveObjectPacket(24382, 0, -1, 0, 0);
		}
		return true;
	case 406:	
		if(CQzjEoCRPc.isMyControlObject() && IsOnHolyFlame(CQzjEoCRPc))	
		{
			CQzjEoCRPc.sq_StartWrite();
			CQzjEoCRPc.sq_WriteDword(SKILL_HOLYFLAME);
			CQzjEoCRPc.sq_WriteDword(8);
			CQzjEoCRPc.sq_WriteDword(CQVXElmAiCc);
			CQzjEoCRPc.sq_WriteDword(sq_GetCurrentAttackBonusRate(CQzjEoCRPc));
			CQzjEoCRPc.sq_SendCreatePassiveObjectPacket(24382, 0, -1, 0, 0);
		}
		return true;
	}
	return true;
}



function onAfterSetState_ATPriestJumpAttack(CQGBABtsWh, CQhFdg8QLoHb, CQppAmL4h, CQ3QcspJAvB)
{
	if(!CQGBABtsWh) return;
	
	local CQqzCCbp = sq_GetSkillLevel(CQGBABtsWh, SKILL_CRUSADE);
	if(CQqzCCbp)
	{
		CQGBABtsWh.sq_SetCurrentAttackInfo(ATK_CRUSADEJUMPATTACK);
		local CQK9eddhmB = CQGBABtsWh.sq_GetPowerWithPassive(SKILL_CRUSADE, 7, 4,-1, 1.0);
		CQGBABtsWh.sq_SetCurrentAttackPower(CQK9eddhmB);
	}
	if(IsOnHolyFlame(CQGBABtsWh))
	{
		CQGBABtsWh.getVar("Create").setBool(0, false);
		sq_GetCurrentAttackInfo(CQGBABtsWh).setElement(ENUM_ELEMENT_LIGHT);
	}
	if(IsOnDepravitySevenSins(CQGBABtsWh))
		CQGBABtsWh.sq_PlaySound("PW_JUMPATK_DM");
	
}

function onKeyFrameFlag_ATPriestJumpAttack(CQTN6nX1Bcps, CQsGspaFz)
{
	if (!CQTN6nX1Bcps) return false;
	CQTN6nX1Bcps.resetHitObjectList();
	CQTN6nX1Bcps.sq_PlaySound("SCYTHE_01");
	return true;
}

function onProcCon_ATPriestJumpAttack(CQ6ETLjbpXS)
{
	if(!CQ6ETLjbpXS) return;
	local CQews8Mf = CQ6ETLjbpXS.sq_GetCurrentFrameIndex(sq_GetCurrentAnimation(CQ6ETLjbpXS));
	if(!CQ6ETLjbpXS.getVar("Create").getBool(0) && IsOnHolyFlame(CQ6ETLjbpXS) && CQews8Mf > 2)
	{
		CQ6ETLjbpXS.getVar("Create").setBool(0, true);
		CQ6ETLjbpXS.sq_StartWrite();
		CQ6ETLjbpXS.sq_WriteDword(SKILL_HOLYFLAME);
		CQ6ETLjbpXS.sq_WriteDword(7);
		CQ6ETLjbpXS.sq_WriteDword(0);
		CQ6ETLjbpXS.sq_WriteDword(sq_GetCurrentAttackBonusRate(CQ6ETLjbpXS));
		CQ6ETLjbpXS.sq_SendCreatePassiveObjectPacket(24382, 0, -1, 0, 0);
	}
}

function onSetState_ATPriestJumpAttack(CQXxkYABes, CQxdJiet2LqB, CQtfmJkcv, CQB1251V)
{
	if(!CQXxkYABes) return;
	
	if(sq_GetSkillLevel(CQXxkYABes, SKILL_BODYPRESSEDSIN) > 0)	
		CQXxkYABes.getVar("mistress").setBool(0, false);
}

function onProc_ATPriestJumpAttack(CQvJixuPj2)
{
	if(!CQvJixuPj2) return;
	local CQDIRyYeuhsy = CQvJixuPj2.sq_GetCurrentFrameIndex(sq_GetCurrentAnimation(CQvJixuPj2));
	if(!CQvJixuPj2.getVar("mistress").getBool(0) && !IsOnDepravitySevenSins(CQvJixuPj2) && CQDIRyYeuhsy > 1 && sq_GetSkillLevel(CQvJixuPj2, SKILL_BODYPRESSEDSIN) > 0)
	{
		CQvJixuPj2.getVar("mistress").setBool(0, true);
		local CQfWDF77C = CQvJixuPj2.sq_CreateCNRDAnimation("effect/animation/atmistressattack/mistress_jumpattack_slash02.ani");
		CQvJixuPj2.sq_AddStateLayerAnimation(1,CQfWDF77C, 0, 0);
	}
}


function onAfterSetState_ATPriestDashAttack(CQuvR3KZqM, CQMgDToaFvv9, CQn3YrvTz, CQGLVSV4EBe)
{
	if(!CQuvR3KZqM) return;
	
	local CQhOWMIH = sq_GetSkillLevel(CQuvR3KZqM, SKILL_CRUSADE);
	if(CQhOWMIH)
	{
		CQuvR3KZqM.sq_SetCurrentAttackInfo(ATK_CRUSADEJUMPATTACK);
		local CQpt8jqmrO = CQuvR3KZqM.sq_GetPowerWithPassive(SKILL_CRUSADE, 15, 3,-1, 1.0);
		CQuvR3KZqM.sq_SetCurrentAttackPower(CQpt8jqmrO);
	}
	if(IsOnHolyFlame(CQuvR3KZqM))
	{
		CQuvR3KZqM.getVar("Create").setBool(0, false);
		sq_GetCurrentAttackInfo(CQuvR3KZqM).setElement(ENUM_ELEMENT_LIGHT);
	}
	if(IsOnDepravitySevenSins(CQuvR3KZqM))
		CQuvR3KZqM.sq_PlaySound("PW_DASHATK_DM");
}

function onProcCon_ATPriestDashAttack(CQ3bOwghKXfm)
{
	if(!CQ3bOwghKXfm) return;
	local CQqhlOBMg = CQ3bOwghKXfm.sq_GetCurrentFrameIndex(sq_GetCurrentAnimation(CQ3bOwghKXfm));
	if(!CQ3bOwghKXfm.getVar("Create").getBool(0) && IsOnHolyFlame(CQ3bOwghKXfm) && CQqhlOBMg > 2)
	{
		CQ3bOwghKXfm.getVar("Create").setBool(0, true);
		CQ3bOwghKXfm.sq_StartWrite();
		CQ3bOwghKXfm.sq_WriteDword(SKILL_HOLYFLAME);
		CQ3bOwghKXfm.sq_WriteDword(15);
		CQ3bOwghKXfm.sq_WriteDword(0);
		CQ3bOwghKXfm.sq_WriteDword(sq_GetCurrentAttackBonusRate(CQ3bOwghKXfm));
		CQ3bOwghKXfm.sq_SendCreatePassiveObjectPacket(24382, 0, -1, 0, 0);
	}
}

function onSetState_ATPriestDashAttack(CQK4IBPiPsz, CQTZlRzb, CQsPLm4fUk, CQ6yQsGSVENX)
{
	if(!CQK4IBPiPsz) return;
	
	if(sq_GetSkillLevel(CQK4IBPiPsz, SKILL_BODYPRESSEDSIN) > 0 && !IsOnDepravitySevenSins(CQK4IBPiPsz))	
		CQK4IBPiPsz.getVar("mistress").setBool(0, false);
}

function onProc_ATPriestDashAttack(CQeU3Xytl)
{
	if(!CQeU3Xytl) return;
	local CQXmpdxdGhl = CQeU3Xytl.sq_GetCurrentFrameIndex(sq_GetCurrentAnimation(CQeU3Xytl));
	if(!CQeU3Xytl.getVar("mistress").getBool(0) && !IsOnDepravitySevenSins(CQeU3Xytl) && CQXmpdxdGhl > 1 && sq_GetSkillLevel(CQeU3Xytl, SKILL_BODYPRESSEDSIN) > 0)
	{
		CQeU3Xytl.getVar("mistress").setBool(0, true);
		local CQxThn5C = CQeU3Xytl.sq_CreateCNRDAnimation("effect/animation/atmistressattack/mistress_dashattack_slash02.ani");
		CQeU3Xytl.sq_AddStateLayerAnimation(1,CQxThn5C, 0, 0);
	}
}

