function sq_AddFunctionName(CQLJW6eR)
{
	CQLJW6eR.sq_AddFunctionName("proc", "proc_appendage_ReviveWait")
	CQLJW6eR.sq_AddFunctionName("onStart", "onStart_appendage_ReviveWait")
	CQLJW6eR.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ReviveWait")
	CQLJW6eR.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ReviveWait")
	CQLJW6eR.sq_AddFunctionName("onEnd", "onEnd_appendage_ReviveWait")
}

function onVaildTimeEnd_appendage_ReviveWait(CQ7y5skrTByj)
{
	if(!CQ7y5skrTByj)
		return;
	local CQbrpZDXI1b = CQ7y5skrTByj.getParent();
	local CQEiwFfZypd = CQ7y5skrTByj.getSource();
	CQbrpZDXI1b = sq_GetCNRDObjectToSQRCharacter(CQbrpZDXI1b);
	CQEiwFfZypd = sq_GetCNRDObjectToSQRCharacter(CQEiwFfZypd);
	if(!CQbrpZDXI1b || !CQEiwFfZypd)
	{
		CQ7y5skrTByj.setValid(false);
		return;
	}
	CQEiwFfZypd.getVar("revivePlayer").remove_obj_vector(CQbrpZDXI1b);
	CNSquirrelAppendage.sq_RemoveAppendage(CQbrpZDXI1b, "character/atpriest/_1crusader/revive/ap_revive.nut");
	CQbrpZDXI1b.setHp(0, null, true);	
}

function drawAppend_appendage_ReviveWait(CQgNhwmI2ed, CQmGGORQtI, CQJEnBB5Z6lR, CQkwMROKj, CQaxbmlQSJn)
{
	if(!CQgNhwmI2ed || !CQgNhwmI2ed.isValid()) return;
	local CQ5dNs3j = CQgNhwmI2ed.getParent();
	local CQwMyXF2qm = CQgNhwmI2ed.getSource();
	if(!CQ5dNs3j || !CQwMyXF2qm)
	{
		CQgNhwmI2ed.setValid(false);
		return;
	}
	local CQZHddtpNG6Q = sq_GetDistanceObject(CQ5dNs3j, CQwMyXF2qm, true);	
	local CQzaAnznx = CQgNhwmI2ed.getVar("info").get_vector(0);	
	
	local CQOrxp4RHbg = "character/priest/effect/animation/atrevive/revivehelp_00.ani";
	local CQ8YXLpF = "character/priest/effect/animation/atrevive/revivehelp_gray_00.ani";
	local CQWRe8nyrd = CQ5dNs3j.getVar();
	local CQV2XYdY3YZS = CQWRe8nyrd.GetAnimationMap("out", CQ8YXLpF);
	local CQYKeiXBb = CQWRe8nyrd.GetAnimationMap("in", CQOrxp4RHbg);
	sq_AnimationProc(CQZHddtpNG6Q < CQzaAnznx ? CQYKeiXBb:CQV2XYdY3YZS);
	sq_drawCurrentFrame(CQZHddtpNG6Q < CQzaAnznx ? CQYKeiXBb:CQV2XYdY3YZS, CQJEnBB5Z6lR, CQkwMROKj, false);
	
	local CQSI5HaPP81 = "character/priest/effect/animation/atrevive/helpui/help_main_gray_00.ani";
	local CQfWa5Ur = "character/priest/effect/animation/atrevive/helpui/help_main_00.ani";
	local CQWRe8nyrd = CQ5dNs3j.getVar();
	local CQMbJtAXV5I4 = CQWRe8nyrd.GetAnimationMap("HelpOut", CQSI5HaPP81);
	local CQnhUFeeQ = CQWRe8nyrd.GetAnimationMap("HelpIn", CQfWa5Ur);
	sq_AnimationProc(CQZHddtpNG6Q < CQzaAnznx ? CQnhUFeeQ:CQMbJtAXV5I4);
	sq_drawCurrentFrame(CQZHddtpNG6Q < CQzaAnznx ? CQnhUFeeQ:CQMbJtAXV5I4, CQJEnBB5Z6lR, CQkwMROKj, false);
	
	local CQG413klGJH = CQgNhwmI2ed.getAppendageInfo().getValidTime();
	local CQhZUT15 = CQgNhwmI2ed.getTimer().Get();
	local CQqP1rDaaUVa = (CQG413klGJH - CQhZUT15)/1000;
	
	local CQKyiSYq1 =
	{
		["0"]=0,["1"]=1,["2"]=2,["3"]=3,["4"]=4,["5"]=5,["6"]=6,["7"]=7,["8"]=8,["9"]=9
	}
	local CQTUfM7jWR4 = CQWRe8nyrd.GetAnimationMap("Time", "sqr/character/atpriest/_1crusader/revive/respawn/timecount.ani");
	local CQskSjKH = CQqP1rDaaUVa.tostring();
	local CQ66YQoohS = CQskSjKH.len();
	for(local CQeCVOvnAdAV = 0; CQeCVOvnAdAV < CQ66YQoohS; CQeCVOvnAdAV++)
	{
		local CQXSWB816 = CQskSjKH.slice(CQeCVOvnAdAV , CQeCVOvnAdAV + 1);
		local CQxiCRIDmPL = 0;
		if(CQKyiSYq1.rawin(CQXSWB816))
			CQxiCRIDmPL = CQKyiSYq1[CQXSWB816];
		sq_DrawSpecificFrame(CQTUfM7jWR4, CQJEnBB5Z6lR - 15 + 5*CQeCVOvnAdAV, CQkwMROKj - 70, false, CQxiCRIDmPL, false, 1.0);
	}
	return;
}



function onStart_appendage_ReviveWait(CQPmrmqy)
{
	if(!CQPmrmqy) return;
	local CQ9T7sgfze = CQPmrmqy.getSource();
	local CQt7IXNVHLtj = CQPmrmqy.getParent();
	CQt7IXNVHLtj = sq_GetCNRDObjectToSQRCharacter(CQt7IXNVHLtj);
	if(!CQt7IXNVHLtj || !CQ9T7sgfze)
	{
		CQPmrmqy.setValid(false);
		return;
	}
	
	sq_SendMessage(CQt7IXNVHLtj, OBJECT_MESSAGE_GHOST, 1, 0);
	CQt7IXNVHLtj.sendSetMpPacket(1);
	if(CQt7IXNVHLtj.isMyControlObject())
	{
		local CQBVldPPd = CQPmrmqy.getVar("ReviveWDark");
		local CQvDKbwceQs = sq_flashScreen(CQt7IXNVHLtj,  150, 99999, 150, 200, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQBVldPPd.setObject(0,CQvDKbwceQs);
	}
}



function onEnd_appendage_ReviveWait(CQDFqp47)
{
	if(!CQDFqp47)  return;
	local CQRp3LGOv3 = CQDFqp47.getVar("ReviveWDark").getObject(0);
	if(CQRp3LGOv3)
	{
		local CQiQq7yeOUYO = sq_GetCNRDObjectToFlashScreen(CQRp3LGOv3);
		if(CQiQq7yeOUYO)
			CQiQq7yeOUYO.fadeOut();
	}
	
	local CQ1z2YxTj = CQDFqp47.getParent();
	CQ1z2YxTj = sq_GetCNRDObjectToSQRCharacter(CQ1z2YxTj);
	if(CQ1z2YxTj)
		sq_SendMessage(CQ1z2YxTj, OBJECT_MESSAGE_GHOST, 0, 0);
	return;
}
