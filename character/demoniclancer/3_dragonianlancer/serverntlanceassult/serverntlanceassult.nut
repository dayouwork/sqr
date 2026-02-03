
function checkExecutableSkill_ServerntLanceAssult(CQAvWH7Z)
{
	if (!CQAvWH7Z) return false;
	local CQdg85KeLP = sq_FindTarget(CQAvWH7Z, 80, 500, 80, 200);	
	if(!CQdg85KeLP) return false;
	
	local CQy3Oxo = CQAvWH7Z.sq_IsUseSkill(SKILL_SERVERNTLANCEASSULT);
	
	if (CQy3Oxo)
	{
		local CQNLltv4y = CQdg85KeLP.getXPos();				
		local CQbOLFVa6I3 = CQdg85KeLP.getYPos();				
		local CQFtl3Im = CQdg85KeLP.getZPos();		
		local CQX6feu = CQAvWH7Z.getXPos();				
		local CQQIz5IGRYq = CQAvWH7Z.getYPos();				
		local CQ253SBoE = CQAvWH7Z.getZPos() + 150;			
		
		local CQmXpMPgfUJ = (CQQIz5IGRYq - CQ253SBoE) - (CQbOLFVa6I3 - CQFtl3Im);
		local CQJAhjzM = sq_Abs(CQX6feu - CQNLltv4y);
		local CQkuGQ4DK1 = sq_Atan2( CQmXpMPgfUJ.tofloat(), CQJAhjzM.tofloat());
		
		local CQaibOG = CQAvWH7Z.getZPos() > 0 ? 1:0;		
		CQAvWH7Z.sq_StartWrite();
		CQAvWH7Z.sq_WriteDword(SKILL_SERVERNTLANCEASSULT);
		CQAvWH7Z.sq_WriteDword(CQaibOG);		
		CQAvWH7Z.sq_WriteDword(CQAvWH7Z.sq_GetBonusRateWithPassive(SKILL_SERVERNTLANCEASSULT, -1, CQaibOG,1.0));		
		CQAvWH7Z.sq_WriteDword(CQAvWH7Z.sq_GetIntData(SKILL_SERVERNTLANCEASSULT, 4 + CQaibOG));						
		CQAvWH7Z.sq_WriteFloat(CQkuGQ4DK1);		
		sq_SendCreatePassiveObjectPacketPos(CQAvWH7Z, 24384, 0,CQAvWH7Z.getXPos(), CQAvWH7Z.getYPos(), CQaibOG == 0 ? 150:0);
		
		increase_ServerntLanceCount(CQAvWH7Z, false, 5);
		return true;
	}
	return false;
}

function checkCommandEnable_ServerntLanceAssult(CQ5mFBydO)
{
	if (!CQ5mFBydO) return false;
	return true;
}


function po_setCustomData_ServerntLanceAssult(CQwTbRxV4NE, CQZ7Nm5W)
{
	local CQzVysExCP = CQZ7Nm5W.readDword();
	local CQOD9Xn = sq_GetCustomAttackInfo(CQwTbRxV4NE, 69);
	sq_SetCurrentAttackBonusRate(CQOD9Xn, CQZ7Nm5W.readDword());
	sq_SetCurrentAttackInfo(CQwTbRxV4NE, CQOD9Xn);
	CQwTbRxV4NE.getVar().push_vector(CQZ7Nm5W.readDword());	
	if(CQzVysExCP == 0)
	{
		local CQ8oPddOF = CQZ7Nm5W.readFloat();
		CQwTbRxV4NE.setCustomRotate(true, CQ8oPddOF);
		CQwTbRxV4NE.getVar().setFloat(0, CQ8oPddOF);
		if(CQwTbRxV4NE.isMyControlObject())
			CQwTbRxV4NE.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQzVysExCP == 1)
	{
		local CQ8oPddOF = CQZ7Nm5W.readFloat();
		if(CQwTbRxV4NE.isMyControlObject())
			CQwTbRxV4NE.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	
   
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCEASSULT, po_setCustomData_ServerntLanceAssult);


function po_setState_ServerntLanceAssult(CQSlPps6a5, CQf8xLm, CQuNZ71EY)
{
    switch(CQf8xLm)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQSlPps6a5, 89);
		sq_AddDrawOnlyAniFromParent(CQSlPps6a5, "passiveobject/changqing_751675335_new/demoniclancer/animation/servantlanceassult/servantlanceassultshoot_00.ani", 0 ,0 ,0).setCustomRotate(true, CQSlPps6a5.getVar().getFloat(0));
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQSlPps6a5, 90);
        CQSlPps6a5.sq_SetMoveParticle( "particle/stright.ptl", 0.0, sq_ToDegree(CQSlPps6a5.getVar().getFloat(0)));
		sq_SetSpeedToMoveParticle(CQSlPps6a5, 0, 2500);
        break;
    case 12:
		local CQNGwYSkL3I = CQSlPps6a5.getVar().GetAnimationMap("12", "passiveobject/changqing_751675335_new/demoniclancer/animation/servantlanceassult/servantlanceassultshootobject_00_stay.ani");
		CQSlPps6a5.setCurrentAnimation(CQNGwYSkL3I);
        CQSlPps6a5.setTimeEvent(0, CQSlPps6a5.getVar().get_vector(0), 1, false);
		local CQbE5Dr = sq_CreateDrawOnlyObject(CQSlPps6a5, "passiveobject/changqing_751675335_new/demoniclancer/animation/servantlanceassult/hitground_00.ani", 2, true);
		sq_moveWithParent(CQSlPps6a5, CQbE5Dr);
		break;
    case 20:
        setCurrentAnimationFromCutomIndex(CQSlPps6a5, 83);
		sq_CreateDrawOnlyObject(CQSlPps6a5, "character/demoniclancer/effect/animation/servantlanceassult/holdareastart.ani", 2, true);
		local CQbE5Dr = sq_CreateDrawOnlyObject(CQSlPps6a5, "character/demoniclancer/effect/animation/servantlanceassult/holdarealoop.ani", 2, true);
		CQbE5Dr.getCurrentAnimation().setLoop(true);
		destroyObjectByVar(CQSlPps6a5, "pool");
		CQSlPps6a5.getVar("pool").push_obj_vector(CQbE5Dr);
		break;
    case 21:
        setCurrentAnimationFromCutomIndex(CQSlPps6a5, 85);
		CQSlPps6a5.setTimeEvent(1, CQSlPps6a5.getVar().get_vector(0), 1, false);
        break;
    case 22:
		setCurrentAnimationFromCutomIndex(CQSlPps6a5, 84);
		destroyObjectByVar(CQSlPps6a5, "pool");
		sq_CreateDrawOnlyObject(CQSlPps6a5, "character/demoniclancer/effect/animation/servantlanceassult/holdareaend.ani", 2, true);
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCEASSULT, po_setState_ServerntLanceAssult);


function po_onTimeEvent_ServerntLanceAssult(CQgxjk2U51b, CQodHeDg, CQ2MjPYNVS)
{
    switch(CQodHeDg)
    {
    case 0:
        if(CQgxjk2U51b.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQgxjk2U51b);
        break;
    case 1:
        if(CQgxjk2U51b.isMyControlObject())
            CQgxjk2U51b.addSetStatePacket(22, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCEASSULT, po_onTimeEvent_ServerntLanceAssult);


function po_onEndCurrentAni_ServerntLanceAssult(CQmHHN8)
{
    local CQJJUgLvp = CQmHHN8.getState();
    switch(CQJJUgLvp)
    {
    case 22:
        if(CQmHHN8.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQmHHN8);
        break;
    default:
        if(CQmHHN8.isMyControlObject())
            CQmHHN8.addSetStatePacket(CQJJUgLvp + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCEASSULT, po_onEndCurrentAni_ServerntLanceAssult);


function po_onAttack_ServerntLanceAssult(CQksMqpddPR, CQaruIbA, CQ5YfC9WJx, CQwRSfO)
{
	local CQZ2YUQXO = CQksMqpddPR.getState();
    switch(CQZ2YUQXO)
    {
    case 11:
    case 20:
		if(!CQaruIbA.isObjectType(17)) return 0;
		local CQzLAEhI3TM = CQaruIbA.getCurrentAnimation() ? sq_GetHeightObject(CQaruIbA)/2:20;
		sq_AddDrawOnlyAniFromParent(CQaruIbA, "passiveobject/changqing_751675335_new/demoniclancer/animation/servantlanceassult/hit_01.ani", 0 ,0 ,0).setCustomRotate(true, CQksMqpddPR.getVar().getFloat(0));
		if(sq_IsHoldable(CQksMqpddPR,CQaruIbA))
		{
			local CQOOcZNz = CNSquirrelAppendage.sq_AppendAppendage(CQaruIbA, CQksMqpddPR, SKILL_SERVERNTLANCEASSULT, false, "character/demoniclancer/3_dragonianlancer/serverntlanceassult/ap_serverntlanceassult.nut", true);				 
			if(CQOOcZNz) 
			{
				sq_HoldAndDelayDie(CQaruIbA, CQksMqpddPR, true, false, true, 0, 0, ENUM_DIRECTION_NEUTRAL , CQOOcZNz);
				CQaruIbA.setCurrentDirection(sq_GetOppositeDirection(CQksMqpddPR.getDirection()));
				local CQ8tC9A5X3 = sq_AddDrawOnlyAniFromParent(CQaruIbA, "passiveobject/changqing_751675335_new/demoniclancer/animation/servantlanceassult/holding_00.ani", 0 ,0 ,CQzLAEhI3TM);
				sq_moveWithParent(CQaruIbA, CQ8tC9A5X3);
				destroyObjectByVar(CQOOcZNz, "pool");
				CQOOcZNz.getVar("pool").push_obj_vector(CQ8tC9A5X3);
				CQOOcZNz.getVar("info").setBool(0, CQZ2YUQXO == 20 ? true:false);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SERVERNTLANCEASSULT, po_onAttack_ServerntLanceAssult);
