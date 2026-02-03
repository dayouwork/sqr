
function checkExecutableSkill_CruxOfShapiel(CQjD2jFWK)
{
	if (!CQjD2jFWK) return false;
	for(local CQpooQvxbh = 0; CQpooQvxbh < CQjD2jFWK.getMyPassiveObjectCount(24382); CQpooQvxbh++)
	{
		local CQKq2O8XPiX1 = CQjD2jFWK.getMyPassiveObject(24382,CQpooQvxbh);
		if(!CQKq2O8XPiX1) continue;
		if(CQKq2O8XPiX1.getVar("skill").get_vector(0) != SKILL_CRUXOFSHAPIEL) continue;
		if(CQKq2O8XPiX1.getVar().get_vector(0) == 2) continue;
		if(CQKq2O8XPiX1.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_CRUXOFSHAPIEL);
			sq_BinaryWriteDword(2);
			sq_BinaryWriteDword(CQKq2O8XPiX1.getVar().get_vector(1));
			sq_BinaryWriteDword(CQKq2O8XPiX1.getVar().get_vector(2));
			sq_BinaryWriteDword(CQKq2O8XPiX1.getVar().get_vector(3));
			sq_SendCreatePassiveObjectPacketPos(CQKq2O8XPiX1,24382, 0,CQKq2O8XPiX1.getXPos(), CQKq2O8XPiX1.getYPos(), 0);
		}
		
		sq_SendDestroyPacketPassiveObject(CQKq2O8XPiX1);
		return false;
	}

	local CQTloBLIkGQ = CQjD2jFWK.sq_IsUseSkill(SKILL_CRUXOFSHAPIEL);
	if(CQTloBLIkGQ)
	{
		if(CQjD2jFWK.getState() > 100)
			onKeyFrameFlag_CruxOfShapiel(CQjD2jFWK, 410);
		else
			CQjD2jFWK.sq_AddSetStatePacket(STATE_CRUXOFSHAPIEL, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_CruxOfShapiel(CQs8RRpz)
{
	if (!CQs8RRpz) return false;

	return true;
}

function onSetState_CruxOfShapiel(CQ6BDmb6Vy, CQeFvs9KQVdm, CQXpBXOQG, CQxQWdQkdWT)
{
	if(!CQ6BDmb6Vy) return;
	CQ6BDmb6Vy.sq_StopMove();
	CQ6BDmb6Vy.sq_PlaySound("R_PW_CRUXOFSHAPIEL");
	if(CQ6BDmb6Vy.isMyControlObject())
		sq_flashScreen(CQ6BDmb6Vy,150,1800,400,204,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
	CQ6BDmb6Vy.sq_SetCurrentAnimation(ANI_6_CRUXOFSHAPIELREADY_BODY);
	CQ6BDmb6Vy.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_CruxOfShapiel(CQPw8nj2)
{
	if(!CQPw8nj2) return;
	CQPw8nj2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_CruxOfShapiel(CQ9xWpMp1l, CQtd8LAUYeBP)
{
	if (!CQ9xWpMp1l) return false;
	switch(CQtd8LAUYeBP)
	{
	case 410:
		if(CQ9xWpMp1l.isMyControlObject())
		{
			local CQBMO7eRL = 250;
			if(CQ9xWpMp1l.getState() != STATE_CRUXOFSHAPIEL)
				CQBMO7eRL = 0;
			CQ9xWpMp1l.sq_StartWrite();
			CQ9xWpMp1l.sq_WriteDword(SKILL_CRUXOFSHAPIEL);
			CQ9xWpMp1l.sq_WriteDword(0);
			CQ9xWpMp1l.sq_WriteDword(CQ9xWpMp1l.sq_GetPowerWithPassive(SKILL_CRUXOFSHAPIEL, STATE_CRUXOFSHAPIEL, 0,-1, 1.0));
			CQ9xWpMp1l.sq_WriteDword(CQ9xWpMp1l.sq_GetPowerWithPassive(SKILL_CRUXOFSHAPIEL, STATE_CRUXOFSHAPIEL, 1,-1, 1.0));
			CQ9xWpMp1l.sq_WriteDword(CQ9xWpMp1l.sq_GetPowerWithPassive(SKILL_CRUXOFSHAPIEL, STATE_CRUXOFSHAPIEL, 2,-1, 1.0));
			CQ9xWpMp1l.sq_SendCreatePassiveObjectPacket(24382, 0, CQBMO7eRL, -1, 0);
			CQ9xWpMp1l.startSkillCoolTime(SKILL_CRUXOFSHAPIEL, sq_GetSkillLevel(CQ9xWpMp1l, SKILL_CRUXOFSHAPIEL), -1);
		}
		return true;
	}
	return true;
}




function po_onEndCurrentAni_CruxOfShapiel(CQ6viuRM)
{
    if(CQ6viuRM.isMyControlObject())
    {
        switch(CQ6viuRM.getVar().get_vector(0))
        {
        case 0:
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(SKILL_CRUXOFSHAPIEL);
            sq_BinaryWriteDword(1);
            sq_BinaryWriteDword(CQ6viuRM.getVar().get_vector(1));
            sq_BinaryWriteDword(CQ6viuRM.getVar().get_vector(2));
            sq_BinaryWriteDword(CQ6viuRM.getVar().get_vector(3));
            sq_SendCreatePassiveObjectPacketPos(CQ6viuRM, 24382, 0, CQ6viuRM.getXPos(), CQ6viuRM.getYPos(), 0);
            break;
        case 2:

            break;
        }
        sq_SendDestroyPacketPassiveObject(CQ6viuRM);
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFSHAPIEL, po_onEndCurrentAni_CruxOfShapiel);


function po_onTimeEvent_CruxOfShapiel(CQp9Pcxyq9vV, CQRrQ1uv6J, CQiY4kcBmhSR)
{
    switch(CQRrQ1uv6J)
    {
    case 0:
        if(CQiY4kcBmhSR >= 20)
        {
            if(CQp9Pcxyq9vV.isMyControlObject())
            {
                sq_BinaryStartWrite();
                sq_BinaryWriteDword(SKILL_CRUXOFSHAPIEL);
                sq_BinaryWriteDword(2);
                sq_BinaryWriteDword(CQp9Pcxyq9vV.getVar().get_vector(1));
                sq_BinaryWriteDword(CQp9Pcxyq9vV.getVar().get_vector(2));
                sq_BinaryWriteDword(CQp9Pcxyq9vV.getVar().get_vector(3));
                sq_SendCreatePassiveObjectPacketPos(CQp9Pcxyq9vV, 24382, 0, CQp9Pcxyq9vV.getXPos(), CQp9Pcxyq9vV.getYPos(), 0);
            }
            destroyObjectByVar(CQp9Pcxyq9vV, "Pool");
            sq_SendDestroyPacketPassiveObject(CQp9Pcxyq9vV);
        }
        else
            CQp9Pcxyq9vV.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFSHAPIEL, po_onTimeEvent_CruxOfShapiel);


function po_destroy_CruxOfShapiel(CQ1REe6AB)
{
	destroyObjectByVar(CQ1REe6AB, "Pool");
}
destroy_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFSHAPIEL,po_destroy_CruxOfShapiel);

