
function checkExecutableSkill_BlackMirror(CQIMTZ3PvW8BZ)
{
	if (!CQIMTZ3PvW8BZ) return false;
	local CQCrUi8QKNi = CQIMTZ3PvW8BZ.sq_IsUseSkill(SKILL_BLACKMIRROR);
	
	if (CQCrUi8QKNi)
	{
		CQIMTZ3PvW8BZ.sq_IsEnterSkillLastKeyUnits(SKILL_BLACKMIRROR);
		CQIMTZ3PvW8BZ.sq_AddSetStatePacket(STATE_BLACKMIRROR, STATE_PRIORITY_IGNORE_FORCE, false);
		AIMPOINT_ATSWORDMAN = 69;
		return true;
	}
	return false;
}

function checkCommandEnable_BlackMirror(CQ4XGvVa1OBSJg)
{
	if (!CQ4XGvVa1OBSJg) return false;
	return true;
}

function onSetState_BlackMirror(CQxGKlcaKxO2Wu, CQLgnBoqx2PUGs, CQl3MgvjJnl, CQILum81RDJxE)
{
	if(!CQxGKlcaKxO2Wu) return;
	local CQCOfsLoWfUf = sq_GetSkillLevel(CQxGKlcaKxO2Wu, SKILL_BLACKMIRROR);

	CQxGKlcaKxO2Wu.sq_StopMove();
	CQxGKlcaKxO2Wu.sq_PlaySound("SW_BLACK_MIRROR");
	CQxGKlcaKxO2Wu.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLACKMIRRORCAST);
	sq_SetFrameDelayTime(CQxGKlcaKxO2Wu.getCurrentAnimation(), 1, 500);
	
	local CQctSCpn4vN2aB = 100;
	CQctSCpn4vN2aB = CQxGKlcaKxO2Wu.sq_GetDistancePos(CQxGKlcaKxO2Wu.getXPos(), CQxGKlcaKxO2Wu.sq_GetDirection(), CQctSCpn4vN2aB);
	local CQAycdb1nAW = 500;
	local CQdnAnBDA86As = 250;
	CQxGKlcaKxO2Wu.sq_AddAimPointMark(CQctSCpn4vN2aB, CQxGKlcaKxO2Wu.getYPos(), CQAycdb1nAW, CQdnAnBDA86As);
	
	CQxGKlcaKxO2Wu.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
	
	local CQyjcEOyTr = CQxGKlcaKxO2Wu.sq_GetCurrentAni().getDelaySum(0, 4);
	sq_StartDrawCastGauge(CQxGKlcaKxO2Wu, CQyjcEOyTr.tointeger(), true);
	CQxGKlcaKxO2Wu.getVar("BlackMirror").setBool(0, false);
}

function onEndState_BlackMirror(CQN5CLQfoOhQ, CQbXr8jV96DxoC)
{
	if(!CQN5CLQfoOhQ) return;
	sq_EndDrawCastGauge(CQN5CLQfoOhQ);
	CQN5CLQfoOhQ.sq_RemoveAimPointMark();
}

function onEndCurrentAni_BlackMirror(CQFA6YMPQQc)
{
	if(!CQFA6YMPQQc) return;
	if(!CQFA6YMPQQc.isMyControlObject()) return;
	CQFA6YMPQQc.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_BlackMirror(CQgusiAcGKZ3q, CQoUTJx7c4)
{
	if (!CQgusiAcGKZ3q) return false;
	local CQ2kK55Zsm2A = sq_GetSkillLevel(CQgusiAcGKZ3q, SKILL_BLACKMIRROR);
	switch(CQoUTJx7c4)
	{
	case 404:
		CQgusiAcGKZ3q.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		sq_EndDrawCastGauge(CQgusiAcGKZ3q);
		break;
	case 408:
		local CQm7kxHe2GuobO = CQgusiAcGKZ3q.sq_GetAimPosX(CQgusiAcGKZ3q.getXPos(), CQgusiAcGKZ3q.getYPos(), false);
		local CQJVJyult29 = CQgusiAcGKZ3q.sq_GetAimPosY(CQgusiAcGKZ3q.getXPos(), CQgusiAcGKZ3q.getYPos(), false);
		CQgusiAcGKZ3q.sq_RemoveAimPointMark();
		
		if(CQgusiAcGKZ3q.isMyControlObject())
		{
			CQgusiAcGKZ3q.sq_StartWrite();
			CQgusiAcGKZ3q.sq_WriteDword(SKILL_BLACKMIRROR);
			CQgusiAcGKZ3q.sq_WriteDword(0);
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetBonusRateWithPassive(SKILL_BLACKMIRROR, STATE_BLACKMIRROR, 0,1.0));	
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetBonusRateWithPassive(SKILL_BLACKMIRROR, STATE_BLACKMIRROR, 3,1.0));	
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetLevelData(SKILL_BLACKMIRROR, 2, CQ2kK55Zsm2A));						
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetLevelData(SKILL_BLACKMIRROR, 4, CQ2kK55Zsm2A));						
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetLevelData(SKILL_BLACKMIRROR, 5, CQ2kK55Zsm2A));						
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetIntData(SKILL_BLACKMIRROR, 0));										
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetIntData(SKILL_BLACKMIRROR, 7));										
			CQgusiAcGKZ3q.sq_WriteDword(CQgusiAcGKZ3q.sq_GetIntData(SKILL_BLACKMIRROR, 79));									
			sq_SendCreatePassiveObjectPacketPos(CQgusiAcGKZ3q, 24381, 0, CQm7kxHe2GuobO, CQJVJyult29, 0);
		} 
		break;
	}
	return true;
}

function onProcCon_BlackMirror(CQkDmFc4ZnIxn)
{
	if(!CQkDmFc4ZnIxn) return;
	if(!CQkDmFc4ZnIxn.getVar("BlackMirror").getBool(0) && !CQkDmFc4ZnIxn.isDownSkillLastKey())
	{
		CQkDmFc4ZnIxn.getVar("BlackMirror").setBool(0, true);
		CQkDmFc4ZnIxn.sq_GetCurrentAni().setCurrentFrameWithChildLayer(4);
	}
}




function ChangQingATSwordmanFun1BlackMirror(CQao236aUD, CQ5qolaqSdHh)
{
	CQao236aUD.setDirection(1);
	local CQwlRrm37vb5cI = CQ5qolaqSdHh.readDword();
	if(CQwlRrm37vb5cI == 0)
	{
		local CQZ8DSRHpAV = CQ5qolaqSdHh.readDword();
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		CQao236aUD.getVar().push_vector(CQZ8DSRHpAV);					
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		CQao236aUD.getVar().push_vector(CQ5qolaqSdHh.readDword());	
		sq_ChangeDrawLayer(CQao236aUD, 2);
		if(CQao236aUD.isMyControlObject())
			CQao236aUD.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQwlRrm37vb5cI == 1)
	{
		local CQzBvMVoN8rFf = sq_GetCustomAttackInfo(CQao236aUD, 104);
		sq_SetCurrentAttackBonusRate(CQzBvMVoN8rFf, CQ5qolaqSdHh.readDword());
		sq_SetCurrentAttackInfo(CQao236aUD, CQzBvMVoN8rFf);
		
		local CQWFDjIgze = CQao236aUD.getCustomAnimation(211);
		CQWFDjIgze.setLoop(false);
		local CQVGvwqMHOprgB = CQ5qolaqSdHh.readDword() / 100.0;
		CQWFDjIgze.setImageRateFromOriginal(CQVGvwqMHOprgB, CQVGvwqMHOprgB);
		CQWFDjIgze.setAutoLayerWorkAnimationAddSizeRate(CQVGvwqMHOprgB);
		sq_SetAttackBoundingBoxSizeRate(CQWFDjIgze, CQVGvwqMHOprgB, CQVGvwqMHOprgB, CQVGvwqMHOprgB);
		CQao236aUD.setCurrentAnimation(CQWFDjIgze);
	}
	else if(CQwlRrm37vb5cI == 2)
	{
		local CQzBvMVoN8rFf = sq_GetCustomAttackInfo(CQao236aUD, 102);
		sq_SetCurrentAttackBonusRate(CQzBvMVoN8rFf, CQ5qolaqSdHh.readDword());
		sq_SetCurrentAttackInfo(CQao236aUD, CQzBvMVoN8rFf);
		
		local CQWFDjIgze = CQao236aUD.getCustomAnimation(211);
		CQWFDjIgze.setLoop(false);
		local CQVGvwqMHOprgB = CQ5qolaqSdHh.readDword() / 100.0;
		CQWFDjIgze.setImageRateFromOriginal(CQVGvwqMHOprgB, CQVGvwqMHOprgB);
		CQWFDjIgze.setAutoLayerWorkAnimationAddSizeRate(CQVGvwqMHOprgB);
		sq_SetAttackBoundingBoxSizeRate(CQWFDjIgze, CQVGvwqMHOprgB, CQVGvwqMHOprgB, CQVGvwqMHOprgB);
		CQao236aUD.setCurrentAnimation(CQWFDjIgze);
	}
	
}


function ChangQingATSwordmanFun2BlackMirror(CQudOmlVb4LV, CQMMls3tXmmFNV, CQnJLCGxkGM)
{
	switch(CQMMls3tXmmFNV)
	{
	case 10:
		local CQFsldb7igyrM = CQudOmlVb4LV.getVar().GetAnimationMap("10", "character/swordman/effect/animation/atblackmirror/move_shadow.ani");
		CQudOmlVb4LV.setCurrentAnimation(CQFsldb7igyrM);
		break;
	case 11:	
		local CQFsldb7igyrM = CQudOmlVb4LV.getVar().GetAnimationMap("11", "character/swordman/effect/animation/atblackmirror/bottom_00.ani");
		CQudOmlVb4LV.setCurrentAnimation(CQFsldb7igyrM);
		
		CQudOmlVb4LV.setTimeEvent(0, 9000, 1, false);
		CQudOmlVb4LV.setTimeEvent(1, 100, 1, false);
		CQudOmlVb4LV.setTimeEvent(2, 1120, 1, false);	
		CQudOmlVb4LV.setTimeEvent(3, 2240, 1, false);	
		CQudOmlVb4LV.setTimeEvent(4, 300, 0, true);	
		break;
	case 12:
		
		break;
	}
}


function ChangQingATSwordmanFun4BlackMirror(CQoYQpZwQDs, CQ2R3LE6FdjTC, CQm2p8nLxv)
{
	switch(CQ2R3LE6FdjTC)
	{
	case 0:
		destroyObjectByVar(CQoYQpZwQDs, "mirrorEffects");
		if(CQoYQpZwQDs.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQoYQpZwQDs);
		break;
	case 1:
		local CQJKhYdEaAvN = CQoYQpZwQDs.getVar().get_vector(6)*0.01;
		destroyObjectByVar(CQoYQpZwQDs, "mirrorEffects");
		local CQkIGiPkR8CJKw = CQoYQpZwQDs.getDirection() == 0 ? -1:1;
		local CQaWnJw3Wew = [
			[-(150*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), -(30*CQJKhYdEaAvN).tointeger()], [(150*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), -(30*CQJKhYdEaAvN).tointeger()], [-(200*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), 0], [(200*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), 0], [-(150*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), (30*CQJKhYdEaAvN).tointeger()], [(150*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), (30*CQJKhYdEaAvN).tointeger()], [-(50*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), -(60*CQJKhYdEaAvN).tointeger()], [(50*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), -(60*CQJKhYdEaAvN).tointeger()], [-(50*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), (60*CQJKhYdEaAvN).tointeger()], [(50*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), (60*CQJKhYdEaAvN).tointeger()], [-(100*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), 0], [(100*CQkIGiPkR8CJKw*CQJKhYdEaAvN).tointeger(), 0]
		];
		
		foreach(CQQcoL9Pug, info in CQaWnJw3Wew)
		{
			local CQ5vF5jGLO3tL = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror0" + CQQcoL9Pug.tostring() + "_start_09.ani";
			if(CQQcoL9Pug > 9)
				CQ5vF5jGLO3tL = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror" + CQQcoL9Pug.tostring() + "_start_09.ani";
			local CQwgbx1Un6 = sq_AddDrawOnlyAniFromParent(CQoYQpZwQDs, CQ5vF5jGLO3tL, info[0], info[1], 0);
			local CQZ3NtSgAQfT = CQwgbx1Un6.getCurrentAnimation();
			CQZ3NtSgAQfT.setImageRateFromOriginal(CQJKhYdEaAvN, CQJKhYdEaAvN);
			CQZ3NtSgAQfT.setAutoLayerWorkAnimationAddSizeRate(CQJKhYdEaAvN);
			CQoYQpZwQDs.getVar("mirrorEffects").push_obj_vector(CQwgbx1Un6);
			CQoYQpZwQDs.getVar("mirror" + CQQcoL9Pug.tostring()).setBool(0, false);
		}
		if(CQoYQpZwQDs.isMyControlObject())
		{
			sq_SetMyShake(CQoYQpZwQDs, 3, 120);
			
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_BLACKMIRROR);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQoYQpZwQDs.getVar().get_vector(5));
			sq_BinaryWriteDword(CQoYQpZwQDs.getVar().get_vector(6));
			sq_SendCreatePassiveObjectPacket(CQoYQpZwQDs, 24381, 0, 0, 0, 0, CQoYQpZwQDs.getDirection());
		}
		break;
	case 2:
	case 3:
		if(CQoYQpZwQDs.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_BLACKMIRROR);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQoYQpZwQDs.getVar().get_vector(0));
			sq_BinaryWriteDword(CQoYQpZwQDs.getVar().get_vector(6));
			sq_SendCreatePassiveObjectPacket(CQoYQpZwQDs, 24381, 0, 0, 0, 0, CQoYQpZwQDs.getDirection());
		}
		break;
	case 4:	
		local CQz4yFrM6JP8Gq = CQoYQpZwQDs.getObjectManager();
		local CQ9gCwghDV3m = (CQoYQpZwQDs.getVar().get_vector(6)*0.01*200).tointeger();
		local CQvCQ59yHJJ = CQoYQpZwQDs.getVar().get_vector(2);
		local CQEL2QwS5Z = CQoYQpZwQDs.getVar().get_vector(3);
		local CQXBLRLVVr = CQoYQpZwQDs.getVar().get_vector(4);
		for(local CQQcoL9Pug = 0; CQQcoL9Pug < CQz4yFrM6JP8Gq.getCollisionObjectNumber(); CQQcoL9Pug++)
		{
			local CQLfg8ZcCuGY = CQz4yFrM6JP8Gq.getCollisionObject(CQQcoL9Pug);
			if(!CQLfg8ZcCuGY.isObjectType(17)) continue;
			local CQl1DYE8TNbgdo = sq_GetDistanceObject(CQLfg8ZcCuGY, CQoYQpZwQDs, true);
			if(CQl1DYE8TNbgdo > CQ9gCwghDV3m) continue;	
			if(CQLfg8ZcCuGY.getTeam() == CQoYQpZwQDs.getTeam())	
			{
				if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQLfg8ZcCuGY, "character/atswordman/2_darktempler/blackmirror/ap_blackmirror.nut"))
				{
					local CQIJviUOFYV = CNSquirrelAppendage.sq_AppendAppendage(CQLfg8ZcCuGY, CQoYQpZwQDs, SKILL_BLACKMIRROR, false, "character/atswordman/2_darktempler/blackmirror/ap_blackmirror.nut", true);
					CQIJviUOFYV.getAppendageInfo().setValidTime(CQvCQ59yHJJ);
					CQIJviUOFYV.getVar("info").clear_vector();
					CQIJviUOFYV.getVar("info").push_vector(CQEL2QwS5Z);
					CQIJviUOFYV.getVar("info").push_vector(CQXBLRLVVr);
					
					local CQ7sDHfe9te6M = CQoYQpZwQDs.getVar().get_vector(7)*10;
					local CQrrv5ClQC = CQIJviUOFYV.sq_getChangeStatus("blackmirror");
					if(!CQrrv5ClQC)
						CQrrv5ClQC = CQIJviUOFYV.sq_AddChangeStatus("blackmirror",CQLfg8ZcCuGY, CQoYQpZwQDs, 0, 11, false, CQ7sDHfe9te6M );
					else
					{
						CQrrv5ClQC.clearParameter();
						CQrrv5ClQC.addParameter(11, false, CQ7sDHfe9te6M.tofloat());
					}
				}
			}
			else	
			{
				if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQLfg8ZcCuGY, "character/atswordman/2_darktempler/blackmirror/ap_blackmirrormob.nut"))
				{
					local CQIJviUOFYV = CNSquirrelAppendage.sq_AppendAppendage(CQLfg8ZcCuGY, CQoYQpZwQDs, SKILL_BLACKMIRROR, false, "character/atswordman/2_darktempler/blackmirror/ap_blackmirrormob.nut", true);
					CQIJviUOFYV.getVar("info").clear_vector();
					CQIJviUOFYV.getVar("info").push_vector(CQ9gCwghDV3m);
				}
			}
		}
		break;
	}
	return false;
}


function ChangQingATSwordmanFun3BlackMirror(CQcRWtkacIRaCi)
{
	local CQA28F1qsZA = CQcRWtkacIRaCi.getState();
	switch(CQA28F1qsZA)
	{
	case 12:
		break;
	case 10:
	case 11:
		if(CQcRWtkacIRaCi.isMyControlObject())
			CQcRWtkacIRaCi.addSetStatePacket(CQA28F1qsZA + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQcRWtkacIRaCi.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQcRWtkacIRaCi);
		break;
	}
}


function ChangQingATSwordmanFun7BlackMirror(CQdKO3S3gTzbV)
{
	for(local CQyIzTrHta = 0; CQyIzTrHta < CQdKO3S3gTzbV.getVar("mirrorEffects").get_obj_vector_size(); CQyIzTrHta++)
	{
		local CQNWLrTo53m7 = CQdKO3S3gTzbV.getVar("mirrorEffects").get_obj_vector(CQyIzTrHta);
		if(!CQNWLrTo53m7) continue;
		local CQbblVJhUjMBLb = CQNWLrTo53m7.getCurrentAnimation();
		if(CQbblVJhUjMBLb.isLoop())	
		{
			local CQFnLfoMSot = CQbblVJhUjMBLb.getCurrentTime();
			if(CQFnLfoMSot > 3000)
			{
				CQNWLrTo53m7.setValid(false);
				local CQgjQUvDl17sO = CQdKO3S3gTzbV.getDirection() == 0 ? -1:1;
				local CQo54E8bpb = CQdKO3S3gTzbV.getVar().get_vector(6)*0.01;
				local CQJXpZLdNujbPJ = [
					[-(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(30*CQo54E8bpb).tointeger()], [(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(30*CQo54E8bpb).tointeger()], [-(200*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0], [(200*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0], [-(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (30*CQo54E8bpb).tointeger()], [(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (30*CQo54E8bpb).tointeger()], [-(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(60*CQo54E8bpb).tointeger()], [(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(60*CQo54E8bpb).tointeger()], [-(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (60*CQo54E8bpb).tointeger()], [(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (60*CQo54E8bpb).tointeger()], [-(100*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0], [(100*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0]
				];
				
				local CQkAh9pVwBF = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror0" + CQyIzTrHta.tostring() + "_end_00.ani";
				if(CQyIzTrHta > 9)
					CQkAh9pVwBF = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror" + CQyIzTrHta.tostring() + "_end_00.ani";
				local CQauGvgtHYYlA = sq_AddDrawOnlyAniFromParent(CQdKO3S3gTzbV, CQkAh9pVwBF, CQJXpZLdNujbPJ[CQyIzTrHta][0], CQJXpZLdNujbPJ[CQyIzTrHta][1], 0);
				local CQbblVJhUjMBLb = CQauGvgtHYYlA.getCurrentAnimation();
				CQbblVJhUjMBLb.setImageRateFromOriginal(CQo54E8bpb, CQo54E8bpb);
				CQbblVJhUjMBLb.setAutoLayerWorkAnimationAddSizeRate(CQo54E8bpb);
				CQdKO3S3gTzbV.getVar("mirrorEffects").set_obj_vector(CQyIzTrHta, CQauGvgtHYYlA);
			}
		}
		else
		{
			if(sq_IsEnd(CQbblVJhUjMBLb))
			{
				CQNWLrTo53m7.setValid(false);
				local CQgjQUvDl17sO = CQdKO3S3gTzbV.getDirection() == 0 ? -1:1;
				local CQo54E8bpb = CQdKO3S3gTzbV.getVar().get_vector(6)*0.01;
				local CQJXpZLdNujbPJ = [
					[-(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(30*CQo54E8bpb).tointeger()], [(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(30*CQo54E8bpb).tointeger()], [-(200*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0], [(200*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0], [-(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (30*CQo54E8bpb).tointeger()], [(150*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (30*CQo54E8bpb).tointeger()], [-(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(60*CQo54E8bpb).tointeger()], [(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), -(60*CQo54E8bpb).tointeger()], [-(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (60*CQo54E8bpb).tointeger()], [(50*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), (60*CQo54E8bpb).tointeger()], [-(100*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0], [(100*CQgjQUvDl17sO*CQo54E8bpb).tointeger(), 0]
				];
				
				local CQOSyuM6XZdur = sq_GetAniFrameNumber(CQbblVJhUjMBLb, 0);
				if(CQOSyuM6XZdur == 11)	
				{
					local CQkAh9pVwBF = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror0" + CQyIzTrHta.tostring() + "_attack_05.ani";
					if(CQyIzTrHta > 9)
						CQkAh9pVwBF = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror" + CQyIzTrHta.tostring() + "_attack_05.ani";
					local CQauGvgtHYYlA = sq_AddDrawOnlyAniFromParent(CQdKO3S3gTzbV, CQkAh9pVwBF, CQJXpZLdNujbPJ[CQyIzTrHta][0], CQJXpZLdNujbPJ[CQyIzTrHta][1], 0);
					local CQbblVJhUjMBLb = CQauGvgtHYYlA.getCurrentAnimation();
					CQbblVJhUjMBLb.setImageRateFromOriginal(CQo54E8bpb, CQo54E8bpb);
					CQbblVJhUjMBLb.setAutoLayerWorkAnimationAddSizeRate(CQo54E8bpb);
					CQdKO3S3gTzbV.getVar("mirrorEffects").set_obj_vector(CQyIzTrHta, CQauGvgtHYYlA);
				}
				else if(CQOSyuM6XZdur == 14)	
				{
					local CQkAh9pVwBF = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror0" + CQyIzTrHta.tostring() + (CQdKO3S3gTzbV.getVar("mirror" + CQyIzTrHta.tostring()).getBool(0) ? "_loop_05.ani":"_attack_05.ani");
					if(CQyIzTrHta > 9)
						CQkAh9pVwBF = "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/mirror" + CQyIzTrHta.tostring() + (CQdKO3S3gTzbV.getVar("mirror" + CQyIzTrHta.tostring()).getBool(0) ? "_loop_05.ani":"_attack_05.ani");
					local CQauGvgtHYYlA = sq_AddDrawOnlyAniFromParent(CQdKO3S3gTzbV, CQkAh9pVwBF, CQJXpZLdNujbPJ[CQyIzTrHta][0], CQJXpZLdNujbPJ[CQyIzTrHta][1], 0);
					local CQbblVJhUjMBLb = CQauGvgtHYYlA.getCurrentAnimation();
					CQbblVJhUjMBLb.setImageRateFromOriginal(CQo54E8bpb, CQo54E8bpb);
					CQbblVJhUjMBLb.setAutoLayerWorkAnimationAddSizeRate(CQo54E8bpb);	
					CQdKO3S3gTzbV.getVar("mirrorEffects").set_obj_vector(CQyIzTrHta, CQauGvgtHYYlA);
					CQdKO3S3gTzbV.getVar("mirror" + CQyIzTrHta.tostring()).setBool(0, true);
				}
				else if(CQOSyuM6XZdur == 12)	
				{
					destroyObjectByVar(CQdKO3S3gTzbV, "mirrorEffects");
					if(CQdKO3S3gTzbV.isMyControlObject())
						sq_SendDestroyPacketPassiveObject(CQdKO3S3gTzbV);
					break;
				}
			}
		}
	}
}
