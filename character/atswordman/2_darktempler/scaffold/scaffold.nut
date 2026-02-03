
function checkExecutableSkill_Scaffold(CQcxafSM6wIPe)
{
	if (!CQcxafSM6wIPe) return false;
	local CQydjUrDmKku = CQcxafSM6wIPe.sq_IsUseSkill(SKILL_SCAFFOLD);
	
	if (CQydjUrDmKku)
	{
		CQcxafSM6wIPe.sq_AddSetStatePacket(STATE_SCAFFOLD, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Scaffold(CQN1HaltBjGmc6)
{
	if (!CQN1HaltBjGmc6) return false;
	return true;
}

function onSetState_Scaffold(CQvJUZKdzqb, CQDs19oVEHVd, CQRrivvOfge1TH, CQiYfo8xeu4)
{
	if(!CQvJUZKdzqb) return;

	CQvJUZKdzqb.sq_StopMove();
	CQvJUZKdzqb.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SCAFFOLD);
	CQvJUZKdzqb.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Scaffold(CQ1RSKL7JFpXl)
{
	if(!CQ1RSKL7JFpXl) return;
	if(!CQ1RSKL7JFpXl.isMyControlObject()) return;
	CQ1RSKL7JFpXl.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_Scaffold(CQUgf6pLvf, CQH3ScgwOtAp)
{
	if (!CQUgf6pLvf) return false;
	local CQjLYuBTjCzwhG = sq_GetSkillLevel(CQUgf6pLvf, SKILL_SCAFFOLD);
	
	if(CQUgf6pLvf.isMyControlObject())
	{
		CQUgf6pLvf.sq_StartWrite();
		CQUgf6pLvf.sq_WriteDword(SKILL_SCAFFOLD);
		CQUgf6pLvf.sq_WriteDword(0);
		CQUgf6pLvf.sq_WriteDword(CQUgf6pLvf.sq_GetBonusRateWithPassive(SKILL_SCAFFOLD, STATE_SCAFFOLD, 1,1.0));	
		CQUgf6pLvf.sq_WriteDword(CQUgf6pLvf.sq_GetBonusRateWithPassive(SKILL_SCAFFOLD, STATE_SCAFFOLD, 2,1.0));	
		CQUgf6pLvf.sq_WriteDword(CQUgf6pLvf.sq_GetIntData(SKILL_SCAFFOLD, 0));									
		CQUgf6pLvf.sq_WriteDword(CQUgf6pLvf.sq_GetLevelData(SKILL_SCAFFOLD, 0, CQjLYuBTjCzwhG));						
		CQUgf6pLvf.sq_WriteDword(CQUgf6pLvf.sq_GetIntData(SKILL_SCAFFOLD, 13));									
		CQUgf6pLvf.sq_SendCreatePassiveObjectPacket(24381, 0, 30, 0, 80);
	} 
	
	return true;
}


function ChangQingATSwordmanFun1Scaffold(CQEOCGO3u9K, CQ4tr4wECrmgj)
{
	local CQQb7ljmqZ = CQ4tr4wECrmgj.readDword();
	if(CQQb7ljmqZ == 0)
	{
		local CQLhIWM3FTtX = sq_GetCustomAttackInfo(CQEOCGO3u9K, 94);
		sq_SetCurrentAttackBonusRate(CQLhIWM3FTtX, CQ4tr4wECrmgj.readDword());
		sq_SetCurrentAttackInfo(CQEOCGO3u9K, CQLhIWM3FTtX);
		
		CQEOCGO3u9K.getVar().push_vector(CQ4tr4wECrmgj.readDword());	
		CQEOCGO3u9K.getVar().push_vector(CQ4tr4wECrmgj.readDword());	
		CQEOCGO3u9K.getVar().push_vector(CQ4tr4wECrmgj.readDword());	
		CQEOCGO3u9K.getVar().push_vector(CQ4tr4wECrmgj.readDword());	
		
		if(CQEOCGO3u9K.isMyControlObject())
			CQEOCGO3u9K.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQQb7ljmqZ == 1)
	{
		local CQLhIWM3FTtX = sq_GetCustomAttackInfo(CQEOCGO3u9K, 95);
		sq_SetCurrentAttackBonusRate(CQLhIWM3FTtX, CQ4tr4wECrmgj.readDword());
		sq_SetCurrentAttackInfo(CQEOCGO3u9K, CQLhIWM3FTtX);
		
		CQEOCGO3u9K.getVar().push_vector(CQ4tr4wECrmgj.readDword());	
		CQEOCGO3u9K.getVar().push_vector(CQ4tr4wECrmgj.readDword());	
		
		if(CQEOCGO3u9K.isMyControlObject())
			CQEOCGO3u9K.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
		
}


function ChangQingATSwordmanFun2Scaffold(CQIXs1xiaKs, CQ7ATk5g1jjw1, CQruKeHNrm)
{
	switch(CQ7ATk5g1jjw1)
	{
	case 10:	
		setCurrentAnimationFromCutomIndex(CQIXs1xiaKs, 190);
		CQIXs1xiaKs.sq_SetMoveParticle( "particle/magicswordshoot.ptl", 0.0, 0.0);
		sq_SetSpeedToMoveParticle(CQIXs1xiaKs, 0, 1000);
		break;
	case 11:	
		CQIXs1xiaKs.sq_RemoveMoveParticle();
		setCurrentAnimationFromCutomIndex(CQIXs1xiaKs, 190);
		local CQCUqPuSKHYg = (CQIXs1xiaKs.getYPos() - CQIXs1xiaKs.getZPos()) - (sq_GetVectorData(CQruKeHNrm, 1) - 0);
		local CQdk2NcvggC4By = sq_Abs(CQIXs1xiaKs.getXPos() - sq_GetVectorData(CQruKeHNrm, 0));
		local CQy6ohX9PuwCL = sq_Atan2( CQCUqPuSKHYg.tofloat(), CQdk2NcvggC4By.tofloat());
		CQIXs1xiaKs.sq_SetMoveParticle( "particle/magicswordshoot.ptl", 0.0, sq_ToDegree(CQy6ohX9PuwCL));
		sq_SetSpeedToMoveParticle(CQIXs1xiaKs, 0, 1000);
		break;
	case 12:	
		CQIXs1xiaKs.sq_RemoveMoveParticle();
		local CQNCgqsC5D = CQIXs1xiaKs.getCustomAnimation(191);
		local CQbSoImWUfiG = CQIXs1xiaKs.getVar().get_vector(3) / 100.0;
		CQNCgqsC5D.setImageRateFromOriginal(CQbSoImWUfiG, CQbSoImWUfiG);
		CQNCgqsC5D.setAutoLayerWorkAnimationAddSizeRate(CQbSoImWUfiG);
		sq_SetAttackBoundingBoxSizeRate(CQNCgqsC5D, CQbSoImWUfiG, CQbSoImWUfiG, CQbSoImWUfiG);
		CQIXs1xiaKs.setCurrentAnimation(CQNCgqsC5D);
		
		if(!CQIXs1xiaKs.isMyControlObject()) break;
		sq_SetMyShake(CQIXs1xiaKs, 5, 120);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_SCAFFOLD);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(CQIXs1xiaKs.getVar().get_vector(0));
		sq_BinaryWriteDword(CQIXs1xiaKs.getVar().get_vector(1));
		sq_BinaryWriteDword(CQIXs1xiaKs.getVar().get_vector(2));
		sq_SendCreatePassiveObjectPacket(CQIXs1xiaKs, 24381, 0, 0, 0, 0, CQIXs1xiaKs.getDirection());
		break;
	case 20:	
		setCurrentAnimationFromCutomIndex(CQIXs1xiaKs, 192);
		CQIXs1xiaKs.setTimeEvent(0, CQIXs1xiaKs.getVar().get_vector(1), 1, false);
		
		local CQFigCRxVtdaGJ = CQIXs1xiaKs.getParent();
		if(!CQFigCRxVtdaGJ) break;
		for(local CQgmDfV6lCP = 0; CQgmDfV6lCP < CQFigCRxVtdaGJ.getVar("ScaffoldDamagers").get_obj_vector_size(); CQgmDfV6lCP++)
		{
			local CQoqvUIIp8lbH = CQFigCRxVtdaGJ.getVar("ScaffoldDamagers").get_obj_vector(CQgmDfV6lCP);
			CQoqvUIIp8lbH = sq_GetCNRDObjectToCollisionObject(CQoqvUIIp8lbH);
			if(!CQoqvUIIp8lbH) continue;
			if(sq_IsHoldable(CQIXs1xiaKs, CQoqvUIIp8lbH))
			{
				local CQ2lBETwdr = CNSquirrelAppendage.sq_AppendAppendage(CQoqvUIIp8lbH, CQIXs1xiaKs, SKILL_SCAFFOLD, false, "character/atswordman/2_darktempler/scaffold/ap_scaffold.nut", true);
				if(CQ2lBETwdr)
					sq_HoldAndDelayDie(CQoqvUIIp8lbH, CQIXs1xiaKs, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQ2lBETwdr);
			}
		}
		break;
	case 21:
		local CQNCgqsC5D = CQIXs1xiaKs.getCustomAnimation(193);
		local CQbSoImWUfiG = CQIXs1xiaKs.getVar().get_vector(0) / 100.0;
		CQNCgqsC5D.setImageRateFromOriginal(CQbSoImWUfiG, CQbSoImWUfiG);
		CQNCgqsC5D.setAutoLayerWorkAnimationAddSizeRate(CQbSoImWUfiG);
		sq_SetAttackBoundingBoxSizeRate(CQNCgqsC5D, CQbSoImWUfiG, CQbSoImWUfiG, CQbSoImWUfiG);
		CQIXs1xiaKs.setCurrentAnimation(CQNCgqsC5D);
		if(!CQIXs1xiaKs.isMyControlObject()) break;
		sq_SetMyShake(CQIXs1xiaKs, 5, 120);
		break;
	}
}


function ChangQingATSwordmanFun4Scaffold(CQkGOvWEYQW, CQaE8ozjIK6sD, CQ5wOK42hj)
{
	switch(CQaE8ozjIK6sD)
	{
	case 0:
		if(CQkGOvWEYQW.isMyControlObject())
			CQkGOvWEYQW.addSetStatePacket(21, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Scaffold(CQwxz6pGyogb)
{
	local CQZdZcbnXGDkWo = CQwxz6pGyogb.getState();
	switch(CQZdZcbnXGDkWo)
	{
	case 12:
	case 21:
		if(CQwxz6pGyogb.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQwxz6pGyogb);
		break;
	default:
		if(CQwxz6pGyogb.isMyControlObject())
			CQwxz6pGyogb.addSetStatePacket(CQZdZcbnXGDkWo + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun7Scaffold(CQzMQy9Rmgc)
{
	local CQOH4GZNDuZBt = CQzMQy9Rmgc.getState();
	switch(CQOH4GZNDuZBt)
	{
	case 10:
		if(!CQzMQy9Rmgc.isMyControlObject()) break;
		local CQ8aE4Eu8B = CQzMQy9Rmgc.sq_FindFirstTarget(-20, 300, 100, 120);
		if(CQ8aE4Eu8B)
		{
			local CQWejlnYEf2K = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQWejlnYEf2K);
			sq_IntVectorPush(CQWejlnYEf2K, CQ8aE4Eu8B.getXPos());
			sq_IntVectorPush(CQWejlnYEf2K, CQ8aE4Eu8B.getYPos());
			CQzMQy9Rmgc.addSetStatePacket(11, CQWejlnYEf2K, STATE_PRIORITY_AUTO, false, "");
			break;
		}
		
		if(sq_GetObjectTime(CQzMQy9Rmgc) > 500)
			sq_SendDestroyPacketPassiveObject(CQzMQy9Rmgc);
		break;
	case 11:
		if(!CQzMQy9Rmgc.isMyControlObject()) break;
		local CQVcpWd9MtuOwu = CQzMQy9Rmgc.getCurrentAnimation().getCurrentTime();
		if(CQVcpWd9MtuOwu > 1000)
			sq_SendDestroyPacketPassiveObject(CQzMQy9Rmgc);
		
		if(CQzMQy9Rmgc.getZPos() == 0 && CQzMQy9Rmgc.isMyControlObject())
			CQzMQy9Rmgc.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 20:
		if(!CQzMQy9Rmgc.isMyControlObject()) break;
		sq_setCurrentAxisPos(CQzMQy9Rmgc, 2, sq_GetUniformVelocity(0, 120, sq_GetObjectTime(CQzMQy9Rmgc), CQzMQy9Rmgc.getVar().get_vector(1)/4));
		break;
	}
}


function ChangQingATSwordmanFun6Scaffold(CQffhDPArC9un, CQu1G1erJ8, CQMJnkk8Rrkl, CQnsMw1XOZHdcK)
{
 local CQGOyPSs4Tb = CQffhDPArC9un.getState();
    switch(CQGOyPSs4Tb)
    {
    case 12:
		if(!CQu1G1erJ8.isObjectType(17)) return 0;
		CQffhDPArC9un.getVar("ScaffoldDamagers").push_obj_vector(CQu1G1erJ8);
        break;
    }
    return 0;
}



