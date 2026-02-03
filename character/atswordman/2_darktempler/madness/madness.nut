
function checkExecutableSkill_Madness(CQG5TRyyOFNXYk)
{
	if (!CQG5TRyyOFNXYk) return false;
	local  CQhXKUxYjft = CQG5TRyyOFNXYk.sq_GetSkillLoad(SKILL_EVOLVE);
	if(!CQhXKUxYjft) return false;
	local CQpAqJ5But7ov = CQG5TRyyOFNXYk.sq_GetLevelData(SKILL_MADNESS, 0, sq_GetSkillLevel(CQG5TRyyOFNXYk, SKILL_MADNESS));	
	if(CQhXKUxYjft.getRemainLoadNumber() < CQpAqJ5But7ov)
	{
		CQG5TRyyOFNXYk.startCantUseSkillWarning();
		if (CQG5TRyyOFNXYk.isMessage())
			sq_AddMessage(414);
		return false;
	}
	
	local CQ3i25EP7S = CQG5TRyyOFNXYk.sq_IsUseSkill(SKILL_MADNESS);
	if (CQ3i25EP7S)
	{
		CQG5TRyyOFNXYk.sq_AddSetStatePacket(STATE_MADNESS, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Madness(CQmmoxnrq9hc)
{
	if (!CQmmoxnrq9hc) return false;
	return true;
}

function onSetState_Madness(CQJTgyd8DrFRx, CQk7FFXZzZ, CQaVR3asE7XX, CQ5DDlUlMwQSkN)
{
	if(!CQJTgyd8DrFRx) return;
	local CQwFvrM4rK2 = sq_GetSkillLevel(CQJTgyd8DrFRx, SKILL_MADNESS);
	CQJTgyd8DrFRx.getVar("extraRate").setFloat(0, 0.0);
	CQJTgyd8DrFRx.sq_StopMove();
	CQJTgyd8DrFRx.sq_PlaySound("SW_MADNESS");
	CQJTgyd8DrFRx.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MADNESS_BODY);
	changQingSetAnimationATSwordman(CQJTgyd8DrFRx, "extraRate");
	
	sq_CreateDrawOnlyObject(CQJTgyd8DrFRx, "character/swordman/effect/animation/atmadness/nnatk_floor.ani", 2, true);
	sq_CreateDrawOnlyObject(CQJTgyd8DrFRx, "character/swordman/effect/animation/atmadness/nnatk_stone1.ani", 2, true);
	sq_CreateDrawOnlyObject(CQJTgyd8DrFRx, "character/swordman/effect/animation/atmadness/nnatk_stone2.ani", 2, true);
	
}

function onEndCurrentAni_Madness(CQZpBSSJKkiw6)
{
	if(!CQZpBSSJKkiw6) return;
	if(!CQZpBSSJKkiw6.isMyControlObject()) return;
	CQZpBSSJKkiw6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function getScrollBasisPos_Madness(CQzQtMrqbq)
{
	if (!CQzQtMrqbq) return;
	
	if (CQzQtMrqbq.isMyControlObject())
	{
		local CQOz8jTjPHOR = CQzQtMrqbq.getCurrentAnimation();
		local CQ89Ow2H5gq42S = sq_GetCurrentFrameIndex(CQzQtMrqbq);
		local CQWN8ODoii2 = CQzQtMrqbq.sq_GetStateTimer();
		
		local CQVGOBYnVFuS3 = sq_GetDistancePos(CQzQtMrqbq.getXPos(), CQzQtMrqbq.getDirection(), 300);
		local CQYEzg7Mlf = CQzQtMrqbq.getXPos();
		
		if (CQ89Ow2H5gq42S > 1 && CQ89Ow2H5gq42S < 4)
			CQYEzg7Mlf = sq_GetUniformVelocity(CQYEzg7Mlf, CQVGOBYnVFuS3, CQWN8ODoii2 - CQOz8jTjPHOR.getDelaySum(0, 1), CQOz8jTjPHOR.getDelaySum(2, 3));
		else if (CQ89Ow2H5gq42S >= 4)
		{
			local CQWN8ODoii2 = CQzQtMrqbq.sq_GetStateTimer();
			CQYEzg7Mlf = CQVGOBYnVFuS3;
		}

		CQzQtMrqbq.sq_SetCameraScrollPosition(CQYEzg7Mlf, CQzQtMrqbq.getYPos(), 0); 
		return true;
	}

	return false;
}

function onKeyFrameFlag_Madness(CQfcQsoy9VkrNA, CQnf4Cbdw9H)
{
	if (!CQfcQsoy9VkrNA) return false;
	local CQG1Ed9V1r = sq_GetSkillLevel(CQfcQsoy9VkrNA, SKILL_MADNESS);
	
	switch(CQnf4Cbdw9H)
	{
	case 1:	
		if(CQfcQsoy9VkrNA.isMyControlObject())
		{
			local CQhJjnOPYZV6 = getObjectATSwordmanChangQing(CQfcQsoy9VkrNA, 24381, "skill", SKILL_MADNESS, 10);
			CQhJjnOPYZV6 = sq_GetCNRDObjectToCollisionObject(CQhJjnOPYZV6);
			if(CQhJjnOPYZV6 && CQhJjnOPYZV6.isMyControlObject())
				CQhJjnOPYZV6.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		}
		break;
	case 0:
		if(CQfcQsoy9VkrNA.isMyControlObject())	
		{
			local  CQpsppQxL7eBH1 = CQfcQsoy9VkrNA.sq_GetSkillLoad(SKILL_EVOLVE);
			if(!CQpsppQxL7eBH1) return false;
			local CQ3rhLh7hw5 = CQfcQsoy9VkrNA.sq_GetLevelData(SKILL_MADNESS, 0, sq_GetSkillLevel(CQfcQsoy9VkrNA, SKILL_MADNESS));
			if(CQpsppQxL7eBH1.getRemainLoadNumber() < CQ3rhLh7hw5) break;
			CQpsppQxL7eBH1.decreaseLoadCount(CQ3rhLh7hw5);
			
			sq_flashScreen(CQfcQsoy9VkrNA,0, 60, 60, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQfcQsoy9VkrNA, 5, 120);
			
			CQfcQsoy9VkrNA.sq_StartWrite();
			CQfcQsoy9VkrNA.sq_WriteDword(SKILL_MADNESS);
			CQfcQsoy9VkrNA.sq_WriteDword(0);
			CQfcQsoy9VkrNA.sq_WriteDword(CQfcQsoy9VkrNA.sq_GetBonusRateWithPassive(SKILL_MADNESS, STATE_MADNESS, 1,1.0));	
			CQfcQsoy9VkrNA.sq_WriteDword(CQfcQsoy9VkrNA.sq_GetIntData(SKILL_MADNESS, 0));									
			CQfcQsoy9VkrNA.sq_WriteDword(CQfcQsoy9VkrNA.sq_GetIntData(SKILL_MADNESS, 7));									
			CQfcQsoy9VkrNA.sq_WriteDword(CQfcQsoy9VkrNA.getCurrentAnimation().getDelaySum(7, 16));	
			CQfcQsoy9VkrNA.sq_WriteDword(CQ3rhLh7hw5);																
			CQfcQsoy9VkrNA.sq_WriteFloat(CQfcQsoy9VkrNA.getVar("aniSpeedRate").getFloat(0));
			CQfcQsoy9VkrNA.sq_SendCreatePassiveObjectPacket(24381, 0, CQfcQsoy9VkrNA.sq_GetIntData(SKILL_MADNESS, 0), 0, 0);
		}
		break;
	}
	return true;
}



function ChangQingATSwordmanFun1Madness(CQqYG8NZyKpaJ, CQKRnYPe6j)
{
	local CQT2NiwTmqAb = CQKRnYPe6j.readDword()
	if(CQT2NiwTmqAb == 0)
	{
		local CQs3yJ44DHxjDM = CQKRnYPe6j.readDword();
		local CQ6Ld5GazgL = sq_GetCustomAttackInfo(CQqYG8NZyKpaJ, 108);
		sq_SetCurrentAttackBonusRate(CQ6Ld5GazgL, CQs3yJ44DHxjDM);
		sq_SetCurrentAttackInfo(CQqYG8NZyKpaJ, CQ6Ld5GazgL);

		CQqYG8NZyKpaJ.getVar().push_vector(CQKRnYPe6j.readDword());	
		CQqYG8NZyKpaJ.getVar().push_vector(CQKRnYPe6j.readDword());	
		CQqYG8NZyKpaJ.getVar().push_vector(CQKRnYPe6j.readDword());	
		CQqYG8NZyKpaJ.getVar().push_vector(CQs3yJ44DHxjDM);					
		CQqYG8NZyKpaJ.getVar().push_vector(CQKRnYPe6j.readDword());	
		CQqYG8NZyKpaJ.getVar("speed").setFloat(0, CQKRnYPe6j.readFloat());
		
		if(CQqYG8NZyKpaJ.isMyControlObject())
			CQqYG8NZyKpaJ.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else
	{
		local CQ6Ld5GazgL = sq_GetCustomAttackInfo(CQqYG8NZyKpaJ, 108);
		sq_SetCurrentAttackBonusRate(CQ6Ld5GazgL, CQKRnYPe6j.readDword());
		sq_SetCurrentAttackInfo(CQqYG8NZyKpaJ, CQ6Ld5GazgL);
		
		CQqYG8NZyKpaJ.getVar().push_vector(CQKRnYPe6j.readDword());	
		CQqYG8NZyKpaJ.getVar().push_vector(CQKRnYPe6j.readDword());	
		
		if(CQqYG8NZyKpaJ.isMyControlObject())
			CQqYG8NZyKpaJ.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
		
	}
}


function ChangQingATSwordmanFun2Madness(CQXtdyc3NF, CQxnPF6Hefts, CQPjx3JiJt8OyD)
{
	switch(CQxnPF6Hefts)
	{
	case 10:
		local CQ95XTUgvCs = CQXtdyc3NF.getCustomAnimation(213);
		CQ95XTUgvCs.setSpeedRate(CQXtdyc3NF.getVar("speed").getFloat(0));
		local CQtXerfMO9jUu = CQXtdyc3NF.getVar().get_vector(0) / 270.0;
		CQ95XTUgvCs.setImageRateFromOriginal(CQtXerfMO9jUu, CQtXerfMO9jUu);
		CQ95XTUgvCs.setAutoLayerWorkAnimationAddSizeRate(CQtXerfMO9jUu);
		sq_SetAttackBoundingBoxSizeRate(CQ95XTUgvCs, CQtXerfMO9jUu, CQtXerfMO9jUu, CQtXerfMO9jUu);
		CQXtdyc3NF.setCurrentAnimation(CQ95XTUgvCs);
		sq_ChangeDrawLayer(CQXtdyc3NF, 2);
		
		local CQBA6SCD4r = CQXtdyc3NF.getObjectManager();
		if(!CQBA6SCD4r) break;
		for(local CQvuaMsvuZv9 = 0; CQvuaMsvuZv9 < CQBA6SCD4r.getCollisionObjectNumber(); CQvuaMsvuZv9++)
		{
			local CQDUkjmdCTCMrS = CQBA6SCD4r.getCollisionObject(CQvuaMsvuZv9);
			if(!CQDUkjmdCTCMrS || !CQDUkjmdCTCMrS.isObjectType(17)) continue;
			local CQDUkjmdCTCMrS = sq_GetCNRDObjectToActiveObject(CQDUkjmdCTCMrS);
			if(!CQDUkjmdCTCMrS) continue;
			if(CQDUkjmdCTCMrS.getTeam() == CQXtdyc3NF.getTeam() || sq_GetDistanceObject(CQXtdyc3NF, CQDUkjmdCTCMrS, true) > CQXtdyc3NF.getVar().get_vector(0)/2) continue;
			
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQDUkjmdCTCMrS, "character/atswordman/2_darktempler/madness/ap_madness.nut") && sq_IsHoldable(CQXtdyc3NF, CQDUkjmdCTCMrS))
			{
				local CQU6kODWFK = CNSquirrelAppendage.sq_AppendAppendage(CQDUkjmdCTCMrS, CQXtdyc3NF, SKILL_MADNESS, false, "character/atswordman/2_darktempler/madness/ap_madness.nut", true);
				if(!CQU6kODWFK) continue;
				sq_HoldAndDelayDie(CQDUkjmdCTCMrS, CQXtdyc3NF, true, true, true, 220, 220, ENUM_DIRECTION_NEUTRAL, CQU6kODWFK);
				sq_MoveToAppendageForce(CQDUkjmdCTCMrS, CQXtdyc3NF, CQDUkjmdCTCMrS, 0, 0, 50 - CQDUkjmdCTCMrS.getZPos(), CQXtdyc3NF.getVar().get_vector(2)/2, true, CQU6kODWFK);
				
				CQXtdyc3NF.getVar("damager").push_obj_vector(CQDUkjmdCTCMrS);
			}
		}
		break;
	case 11:
		CQXtdyc3NF.setCurrentAnimation(null);
		if(CQXtdyc3NF.isMyControlObject())
		{
			
		}
		CQXtdyc3NF.setTimeEvent(2, 200, 1, false);		
		CQXtdyc3NF.setTimeEvent(0, 250, 1, false);
		break;
	case 20:
		setCurrentAnimationFromCutomIndex(CQXtdyc3NF, 214);
		CQXtdyc3NF.getVar("pos").push_vector(CQXtdyc3NF.getXPos());
		CQXtdyc3NF.getVar("pos").push_vector(sq_GetDistancePos(CQXtdyc3NF.getXPos(), CQXtdyc3NF.getDirection(), CQXtdyc3NF.getVar().get_vector(0) + 100));
		CQXtdyc3NF.getVar("pos").push_vector(CQXtdyc3NF.getYPos());
		CQXtdyc3NF.getVar("pos").push_vector(CQXtdyc3NF.getYPos());
		CQXtdyc3NF.getVar("pos").push_vector(CQXtdyc3NF.getZPos());
		CQXtdyc3NF.getVar("pos").push_vector(0);
		CQXtdyc3NF.getVar("pos").push_vector(0);	
		CQXtdyc3NF.getVar("pos").push_vector(0);	
		CQXtdyc3NF.setTimeEvent(1, 1, 999, false);
		
		break;
	case 21:
		CQXtdyc3NF.removeAllTimeEvent();
		setCurrentAnimationFromCutomIndex(CQXtdyc3NF, 215);
		break;
	}
}


function ChangQingATSwordmanFun4Madness(CQHCJBWx8jiy, CQjSURl7Epfmv2, CQEi1m3IMHP)
{
	switch(CQjSURl7Epfmv2)
	{
	case 0:
		if(CQHCJBWx8jiy.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQHCJBWx8jiy);
		break;
	case 1:
		sq_AddDrawOnlyAniFromParent(CQHCJBWx8jiy, "passiveobject/changqing_751675335_new/atswordman/animation/atmadness/madness_laser_03.ani", 0, 0, 0).getCurrentAnimation().setLoop(false);
		break;
	case 2:
		local CQ4misFwcgl9b = CQHCJBWx8jiy.getVar().get_vector(4);
		local CQQTRXt6Ku = CQHCJBWx8jiy.getVar().get_vector(0)/2;
		local CQLlSd8KgFUK = [
			[-CQQTRXt6Ku*2/3, 0], [-CQQTRXt6Ku/2, -CQQTRXt6Ku/7], [0, -CQQTRXt6Ku/4], [CQQTRXt6Ku/2, -CQQTRXt6Ku/7], [-CQQTRXt6Ku/2, CQQTRXt6Ku/7], [0, CQQTRXt6Ku/4], [CQQTRXt6Ku/2, CQQTRXt6Ku/7, [CQQTRXt6Ku*2/3, 0]]
		];
		
		foreach(CQl9fnLEtfNO91,info in CQLlSd8KgFUK)
			sq_AddDrawOnlyAniFromParent(CQHCJBWx8jiy, "passiveobject/changqing_751675335_new/atswordman/animation/atmadness/madness_explo_a.ani", CQLlSd8KgFUK[CQl9fnLEtfNO91][0], CQLlSd8KgFUK[CQl9fnLEtfNO91][1], 0);
		
		for(local CQl9fnLEtfNO91 = 0; CQl9fnLEtfNO91 < CQHCJBWx8jiy.getVar("damager").get_obj_vector_size(); CQl9fnLEtfNO91++)
		{
			local CQsNSppk5t = CQHCJBWx8jiy.getVar("damager").get_obj_vector(CQl9fnLEtfNO91);
			CQsNSppk5t = sq_GetCNRDObjectToCollisionObject(CQsNSppk5t);
			if(!CQsNSppk5t) continue;
			if(CQsNSppk5t.isInDamagableState(CQHCJBWx8jiy))
			{
				local CQ6GYLb3UC6o = CQsNSppk5t.getCurrentAnimation() ? sq_GetObjectHeight(CQsNSppk5t)/2:20;
				sq_SendHitObjectPacket(CQHCJBWx8jiy, CQsNSppk5t, 0, 0, CQ6GYLb3UC6o);
				sq_AddDrawOnlyAniFromParent(CQsNSppk5t, "passiveobject/changqing_751675335_new/atswordman/animation/atmadness/madness_explo_a.ani", 0, 0, CQ6GYLb3UC6o);
				sq_SendHitObjectPacket(CQHCJBWx8jiy, CQsNSppk5t, 0, 0, CQ6GYLb3UC6o);
			}
		}
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Madness(CQeEV8dGS9EQ5A)
{
	local CQXwrYXUlrh = CQeEV8dGS9EQ5A.getState();
	switch(CQXwrYXUlrh)
	{
	case 10:
		
			
		break;
	default:
		if(CQeEV8dGS9EQ5A.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQeEV8dGS9EQ5A);
		break;
	}
}


function ChangQingATSwordmanFun6Madness(CQxx7iwgpZDR6, CQPdIHjN9T, CQ9Ml5MuwwZX, CQtHIxAvHKQS2t)
{
	local CQBaTte9Yj2 = CQxx7iwgpZDR6.getTopCharacter();
	CQBaTte9Yj2 = sq_GetCNRDObjectToSQRCharacter(CQBaTte9Yj2);
	if(CQtHIxAvHKQS2t || !CQxx7iwgpZDR6.isMyControlObject() || !CQBaTte9Yj2 || CQxx7iwgpZDR6.getVar("attack").getBool(0)) return 0;
	CQxx7iwgpZDR6.getVar("attack").setBool(0, true);
	local CQveKFkAIouw4 = CQBaTte9Yj2.sq_GetSkillLoad(SKILL_EVOLVE);
	if(!CQveKFkAIouw4) return;
	local CQDcq3HW3H = CQveKFkAIouw4.getRemainLoadNumber();
	local CQ1f3Tu9ygOR = CQBaTte9Yj2.sq_GetLevelData(SKILL_EVOLVE, 0, sq_GetSkillLevel(CQBaTte9Yj2, SKILL_EVOLVE));
	local CQU1prYXXuT = CQ1f3Tu9ygOR - CQDcq3HW3H;	
	if(CQU1prYXXuT > 0)
	{
		if(CQU1prYXXuT >= 15)
			CQveKFkAIouw4.increaseLoadCount(15);
		else
			CQveKFkAIouw4.increaseLoadCount(CQU1prYXXuT);
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQBaTte9Yj2, SKILL_EVOLVE);
	}
    return 0;
}


