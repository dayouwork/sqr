
function checkExecutableSkill_ShadowBinding(CQ2SAQ5Ama)
{
	if (!CQ2SAQ5Ama) return false;
	local CQmicOHWB3oA = getObjectATSwordmanChangQing(CQ2SAQ5Ama, 24381, "skill", SKILL_SHADOWBINDING, 11);
	CQmicOHWB3oA = sq_GetCNRDObjectToCollisionObject(CQmicOHWB3oA);
	if(CQmicOHWB3oA) 
	{
		CQmicOHWB3oA.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		return false;
	}
	
	local CQJmXVu8zURi2l = CQ2SAQ5Ama.sq_IsUseSkill(SKILL_SHADOWBINDING);
	if (CQJmXVu8zURi2l)
	{
		CQ2SAQ5Ama.sq_AddSetStatePacket(STATE_SHADOWBINDING, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_ShadowBinding(CQkTeRdXEFA)
{
	if (!CQkTeRdXEFA) return false;
	return true;
}

function onSetState_ShadowBinding(CQwl6mXIf1, CQZ8saslrbKf, CQzB6Xm5JSU2LP, CQOFa9RKvdM)
{
	if(!CQwl6mXIf1) return;
	local CQ8pkbVqOYtAZ = sq_GetSkillLevel(CQwl6mXIf1, SKILL_SHADOWBINDING);

	CQwl6mXIf1.sq_StopMove();
	CQwl6mXIf1.sq_PlaySound("SW_SHADOW_BINDING");
	CQwl6mXIf1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWBINDING);
	CQwl6mXIf1.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	
	if(CQwl6mXIf1.isMyControlObject())
	{
		CQwl6mXIf1.sq_StartWrite();
		CQwl6mXIf1.sq_WriteDword(SKILL_SHADOWBINDING);
		CQwl6mXIf1.sq_WriteDword(0);
		CQwl6mXIf1.sq_WriteDword(CQwl6mXIf1.sq_GetBonusRateWithPassive(SKILL_SHADOWBINDING, STATE_SHADOWBINDING, 0,1.0));	
		CQwl6mXIf1.sq_WriteDword(CQwl6mXIf1.sq_GetBonusRateWithPassive(SKILL_SHADOWBINDING, STATE_SHADOWBINDING, 1,1.0));	
		CQwl6mXIf1.sq_WriteDword(sq_GetSkillLevel(CQwl6mXIf1, SKILL_SHADOWBINDINGEX));									
		CQwl6mXIf1.sq_WriteDword(CQwl6mXIf1.sq_GetLevelData(SKILL_SHADOWBINDING, 2, CQ8pkbVqOYtAZ));							
		CQwl6mXIf1.sq_WriteDword(CQwl6mXIf1.sq_GetIntData(SKILL_SHADOWBINDING, 2));										
		CQwl6mXIf1.sq_WriteDword(CQwl6mXIf1.sq_GetIntData(SKILL_SHADOWBINDING, 3));										
		CQwl6mXIf1.sq_SendCreatePassiveObjectPacket(24381, 0, 0, -1, 0);
	}
}

function onEndCurrentAni_ShadowBinding(CQWQJprj4P)
{
	if(!CQWQJprj4P) return;
	if(!CQWQJprj4P.isMyControlObject()) return;
	CQWQJprj4P.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}


function ChangQingATSwordmanFun1ShadowBinding(CQVzmKT2u7aE, CQY9172oCejeHW)
{
	local CQSMiYDnqIF = CQY9172oCejeHW.readDword();
	if(CQSMiYDnqIF == 0)
	{
		local CQdHRuW1F5Yh = sq_GetCustomAttackInfo(CQVzmKT2u7aE, 88);
		sq_SetCurrentAttackBonusRate(CQdHRuW1F5Yh, CQY9172oCejeHW.readDword());	
		sq_SetCurrentAttackInfo(CQVzmKT2u7aE, CQdHRuW1F5Yh);
		
		CQVzmKT2u7aE.getVar().push_vector(CQY9172oCejeHW.readDword());	
		CQVzmKT2u7aE.getVar().push_vector(CQY9172oCejeHW.readDword());	
		CQVzmKT2u7aE.getVar().push_vector(CQY9172oCejeHW.readDword());	
		CQVzmKT2u7aE.getVar().push_vector(CQY9172oCejeHW.readDword());	
		CQVzmKT2u7aE.getVar().push_vector(CQY9172oCejeHW.readDword());	
		CQVzmKT2u7aE.getVar().push_vector(CQVzmKT2u7aE.getXPos());			
		
		sq_ChangeDrawLayer(CQVzmKT2u7aE, 2);
		if(CQVzmKT2u7aE.isMyControlObject())
			CQVzmKT2u7aE.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQSMiYDnqIF == 1)
	{
		local CQdHRuW1F5Yh = sq_GetCustomAttackInfo(CQVzmKT2u7aE, 89);
		sq_SetCurrentAttackBonusRate(CQdHRuW1F5Yh, CQY9172oCejeHW.readDword());	
		sq_SetCurrentAttackInfo(CQVzmKT2u7aE, CQdHRuW1F5Yh);
		setCurrentAnimationFromCutomIndex(CQVzmKT2u7aE, 178);
	}
}


function ChangQingATSwordmanFun2ShadowBinding(CQNeR5LyaJQ, CQbcSzpf133Fi, CQFfYtbBYU)
{
	local CQg1VD9PKFde = CQNeR5LyaJQ.getVar().get_vector(4) / 200.0;
	switch(CQbcSzpf133Fi)
	{
	case 10:
		local CQoJW2Zcg1OvWk = CQNeR5LyaJQ.getVar().GetAnimationMap("10", "passiveobject/changqing_751675335_new/atswordman/animation/atshadowbinding/casting_shadowbinding_shadow.ani");
		CQNeR5LyaJQ.setCurrentAnimation(CQoJW2Zcg1OvWk);
		
		break;
	case 11:
		local CQoJW2Zcg1OvWk = CQNeR5LyaJQ.getVar().GetAnimationMap("11", "passiveobject/changqing_751675335_new/atswordman/animation/atshadowbinding/loop_shadowbinding_shadow.ani");
		sq_ClearAttackBox(CQoJW2Zcg1OvWk);		
		sq_AddAttackBox(CQoJW2Zcg1OvWk, -30, -30, -10, (180*CQNeR5LyaJQ.getVar("size").getInt(0) / 220.0).tointeger(), 60, 180);
		CQNeR5LyaJQ.setCurrentAnimation(CQoJW2Zcg1OvWk);
		
		local CQmrIenZ5SJ5t = CQNeR5LyaJQ.getVar().get_vector(2);
		local CQJW7ANeU9 = CQNeR5LyaJQ.getVar().get_vector(3);
		CQNeR5LyaJQ.setTimeEvent(0, CQmrIenZ5SJ5t, 1, false);
		CQNeR5LyaJQ.setTimeEvent(1, CQJW7ANeU9, (CQmrIenZ5SJ5t/CQJW7ANeU9), true);
		break;
	case 12:
		CQNeR5LyaJQ.stopTimeEvent(0);
		local CQoJW2Zcg1OvWk = CQNeR5LyaJQ.getVar().GetAnimationMap("12", "passiveobject/changqing_751675335_new/atswordman/animation/atshadowbinding/loop_shadowbinding_shadow.ani");
		CQNeR5LyaJQ.setCurrentAnimation(CQoJW2Zcg1OvWk);
		ChangQingSizShadowBinding(CQNeR5LyaJQ);
		local CQwglhw5lPW = CQNeR5LyaJQ.getVar("size").getInt(0)/50;
		CQNeR5LyaJQ.setTimeEvent(2, 80, CQwglhw5lPW, true);
		break;
	case 13:
		CQNeR5LyaJQ.stopTimeEvent(2);
		local CQoJW2Zcg1OvWk = CQNeR5LyaJQ.getVar().GetAnimationMap("13", "passiveobject/changqing_751675335_new/atswordman/animation/atshadowbinding/loop_shadowbinding_shadow.ani");
		CQNeR5LyaJQ.setCurrentAnimation(CQoJW2Zcg1OvWk);
		ChangQingSizShadowBinding(CQNeR5LyaJQ);
		CQNeR5LyaJQ.setTimeEvent(3, 500, 1, false);
		break;
	case 14:
		CQNeR5LyaJQ.stopTimeEvent(2);
		local CQoJW2Zcg1OvWk = CQNeR5LyaJQ.getVar().GetAnimationMap("14", "passiveobject/changqing_751675335_new/atswordman/animation/atshadowbinding/end_shadowbinding_shadow.ani");
		CQNeR5LyaJQ.setCurrentAnimation(CQoJW2Zcg1OvWk);
		ChangQingSizShadowBinding(CQNeR5LyaJQ);
		break;
	}
	ChangQingSizShadowBinding(CQNeR5LyaJQ);
}


function ChangQingATSwordmanFun4ShadowBinding(CQOP3VSjeIgn, CQ8ypRcHJ5SkYe, CQWnhU6ovqc)
{
	switch(CQ8ypRcHJ5SkYe)
	{
	case 1:
		local CQVjoaJhIHZNv = CQOP3VSjeIgn.getCurrentAnimation();
		sq_ClearAttackBox(CQVjoaJhIHZNv);		
		sq_AddAttackBox(CQVjoaJhIHZNv, -30, -30, -10, (180*CQOP3VSjeIgn.getVar("size").getInt(0) / 220.0).tointeger(), 60, 180);
		CQOP3VSjeIgn.resetHitObjectList();
		break;
	case 0:
		if(CQOP3VSjeIgn.isMyControlObject())
			CQOP3VSjeIgn.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 2:
		if(!CQOP3VSjeIgn.isMyControlObject()) break;
		local CQY5gXiMh3 = CQOP3VSjeIgn.getVar("size").getInt(0)/50;
		if(CQWnhU6ovqc >= (CQY5gXiMh3 - 1))
			CQOP3VSjeIgn.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
		
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_SHADOWBINDING);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(CQOP3VSjeIgn.getVar().get_vector(3));
		sq_SendCreatePassiveObjectPacket(CQOP3VSjeIgn, 24381, 0, 50*CQWnhU6ovqc, 0, 0, CQOP3VSjeIgn.getDirection());
		break;
	case 3:
		if(CQOP3VSjeIgn.isMyControlObject())
			CQOP3VSjeIgn.addSetStatePacket(14, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3ShadowBinding(CQSXF9YDyU1I)
{
	local CQfAbb7bXFutzl = CQSXF9YDyU1I.getState();
	switch(CQfAbb7bXFutzl)
	{
	case 10:
		if(CQSXF9YDyU1I.isMyControlObject())
			CQSXF9YDyU1I.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQSXF9YDyU1I.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQSXF9YDyU1I);
		break;
	}
}

function CreateAimPointMark(parentObj)
{
	local job = sq_getJob(parentObj);
	local ani = null;

	if(job == ENUM_CHARACTERJOB_AT_MAGE)
	{
		ani = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMark.ani");
		ani.setRGBA(0, 78, 255, 255);
	}
	else if(job == 10)
	{
		if(getroottable().rawin("AIMPOINT_ATSWORDMAN"))
		{
			local CurSkill = AIMPOINT_ATSWORDMAN;
			if(CurSkill == 69)
				ani = sq_CreateAnimation("", "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/magiccircle.ani");
			else if(CurSkill == 82)
				ani = sq_CreateAnimation("", "character/swordman/effect/animation/atjihad/jihad_targettingloop_a.ani");
		}
	}
	else if(job == 9)
	{
		ani = sq_CreateAnimation("", "character/demoniclancer/effect/animation/penetratehead/penetrateheadcircle.ani.ani");
		ani.setLoop(false);
	}

	return ani;
}
function CNAimPointMarkCustomAnimation(obj, parentObj)
{
	if(!obj)
		return false;

	local job = sq_getJob(parentObj);

	if(job == ENUM_CHARACTERJOB_AT_MAGE)
	{
		local ani1 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkDisable.ani");
		local ani2 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkVanish.ani");
		local ani3 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkDisableVanish.ani");
		local ani4 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkEnable.ani");

		if(ani1 && ani2 && ani3 && ani4)
		{
			ani1.setRGBA(0, 78, 255, 255);
			ani2.setRGBA(0, 78, 255, 255);
			ani3.setRGBA(0, 78, 255, 255);
			ani4.setRGBA(0, 78, 255, 255);

			obj.addCustomAnimation(ani1);
			obj.addCustomAnimation(ani2);
			obj.addCustomAnimation(ani3);
			obj.addCustomAnimation(ani4);

			return true;
		}
	}
	else if(job == 9)
	{
		local ani1 = sq_CreateAnimation("", "character/demoniclancer/effect/animation/penetratehead/penetrateheadcircle.ani.ani");
		local ani2 = sq_CreateAnimation("", "character/demoniclancer/effect/animation/penetratehead/penetrateheadcircle.ani.ani");
		local ani3 = sq_CreateAnimation("", "character/demoniclancer/effect/animation/penetratehead/penetrateheadcircle.ani.ani");
		local ani4 = sq_CreateAnimation("", "character/demoniclancer/effect/animation/penetratehead/penetrateheadcircle.ani.ani");
		
		if(ani1 && ani2 && ani3 && ani4)
		{
			obj.addCustomAnimation(ani1);
			obj.addCustomAnimation(ani2);
			obj.addCustomAnimation(ani3);
			obj.addCustomAnimation(ani4);
			return true;
		}
	}
	else if(job == 10)
	{
		if(getroottable().rawin("AIMPOINT_ATSWORDMAN"))
		{
			local CurSkill = AIMPOINT_ATSWORDMAN;
			if(CurSkill == 69)
			{
				local ani1 = sq_CreateAnimation("", "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/magiccircle.ani");
				local ani2 = sq_CreateAnimation("", "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/magiccircle.ani");
				local ani3 = sq_CreateAnimation("", "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/magiccircle.ani");
				local ani4 = sq_CreateAnimation("", "passiveobject/changqing_751675335_new/atswordman/animation/atblackmirror/magiccircle.ani");
				
				ani2.setLoop(false);
				if(ani1 && ani2 && ani3 && ani4)
				{
					obj.addCustomAnimation(ani1);
					obj.addCustomAnimation(ani2);
					obj.addCustomAnimation(ani3);
					obj.addCustomAnimation(ani4);
					return true;
				}
			}
			else if(CurSkill == 82)
			{
				local ani1 = sq_CreateAnimation("", "character/swordman/effect/animation/atjihad/jihad_targettingloop_a.ani");
				local ani2 = sq_CreateAnimation("", "character/swordman/effect/animation/atjihad/jihad_targettingloop_a.ani");
				local ani3 = sq_CreateAnimation("", "character/swordman/effect/animation/atjihad/jihad_targettingloop_a.ani");
				local ani4 = sq_CreateAnimation("", "character/swordman/effect/animation/atjihad/jihad_targettingloop_a.ani");
				
				if(ani1 && ani2 && ani3 && ani4)
				{
					obj.addCustomAnimation(ani1);
					obj.addCustomAnimation(ani2);
					obj.addCustomAnimation(ani3);
					obj.addCustomAnimation(ani4);
					return true;
				}
			}
		}
	}

	return false;
}
function isMovablePos_CNAimPointMark(CQyLBCL8Xlq, CQ7E6sGrXkGXlq, CQa2HYTzt9pz, CQ5KUiJ6Zcgdwk)
{
	if(!CQyLBCL8Xlq)
		return true;

	if(!CQ7E6sGrXkGXlq)
		return true;

	local CQwIMHiKjOS = sq_getJob(CQ7E6sGrXkGXlq);

	if(CQwIMHiKjOS == ENUM_CHARACTERJOB_AT_MAGE)
	{
		return sq_IsMovablePosCollisionObject(CQ7E6sGrXkGXlq, CQa2HYTzt9pz, CQ5KUiJ6Zcgdwk);
	}
	else if(CQwIMHiKjOS == 9)
	{
		return sq_IsMovablePosCollisionObject(CQ7E6sGrXkGXlq, CQa2HYTzt9pz, CQ5KUiJ6Zcgdwk);
	}
	else if(CQwIMHiKjOS == 10)
	{
		return sq_IsMovablePosCollisionObject(CQ7E6sGrXkGXlq, CQa2HYTzt9pz, CQ5KUiJ6Zcgdwk);
	}

	return true;
}


function ChangQingATSwordmanFun7ShadowBinding(CQuuNpsdmf9)
{
	local CQMUtKqVDbIT9 = CQuuNpsdmf9.getState();
	switch(CQMUtKqVDbIT9)
	{
	case 10:
	case 11:
		ChangQingSizShadowBinding(CQuuNpsdmf9);
		break;
	}
}


function ChangQingATSwordmanFun6ShadowBinding(CQnk97gt8S, CQG6PcBcE9MN, CQhC9uO7MryJ5T, CQpSPHQOrP8)
{
	local CQ3Fz43eK7st6 = CQnk97gt8S.getState();
    switch(CQ3Fz43eK7st6)
    {
    case 11:
		if(!CQG6PcBcE9MN.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQnk97gt8S,CQG6PcBcE9MN) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQG6PcBcE9MN, "character/atswordman/2_darktempler/shadowbinding/ap_shadowbinding.nut"))
		{
			local CQqpZzFTRw = CNSquirrelAppendage.sq_AppendAppendage(CQG6PcBcE9MN, CQnk97gt8S, SKILL_SHADOWBINDING, false, "character/atswordman/2_darktempler/shadowbinding/ap_shadowbinding.nut", true);				 
			if(CQqpZzFTRw) 
				sq_HoldAndDelayDie(CQG6PcBcE9MN, CQnk97gt8S, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQqpZzFTRw);
		}
        break;
    }
    return 0;
}


