
function setCustomData_po_ChangQing_751675335_ATSwordman(CQRm3Wa26LF, CQPgvTDn6Jd4Tp)
{
	if(!CQRm3Wa26LF) return;
	local CQ7uCB4gtWfq = CQPgvTDn6Jd4Tp.readDword();
	CQRm3Wa26LF.getVar("skill").clear_vector();
	CQRm3Wa26LF.getVar("skill").push_vector(CQ7uCB4gtWfq);
	
	if(setCustomData_ChangQing_751675335_ATSwordman_Tab.rawin(CQ7uCB4gtWfq))
		setCustomData_ChangQing_751675335_ATSwordman_Tab.rawget(CQ7uCB4gtWfq)(CQRm3Wa26LF, CQPgvTDn6Jd4Tp)
	
	return;
}

function setState_po_ChangQing_751675335_ATSwordman(CQrUeRGN5CP, CQCk6mySUzldb, CQc6ss9vVs)
{
	if(!CQrUeRGN5CP) return;
	local CQACTXZ9lLUL = CQrUeRGN5CP.getVar("skill").get_vector(0);
	
	if(setState_ChangQing_751675335_ATSwordman_Tab.rawin(CQACTXZ9lLUL))
		setState_ChangQing_751675335_ATSwordman_Tab.rawget(CQACTXZ9lLUL)(CQrUeRGN5CP, CQCk6mySUzldb, CQc6ss9vVs);
	
	return;
}

function procAppend_po_ChangQing_751675335_ATSwordman(CQdSJdECpTNXxI)
{
	if(!CQdSJdECpTNXxI) return;
	local CQyoknnWdEW = CQdSJdECpTNXxI.getVar("skill").get_vector(0);
	
	if(procAppend_ChangQing_751675335_ATSwordman_Tab.rawin(CQyoknnWdEW))
		procAppend_ChangQing_751675335_ATSwordman_Tab.rawget(CQyoknnWdEW)(CQdSJdECpTNXxI);
	
	return;
}

function onEndCurrentAni_po_ChangQing_751675335_ATSwordman(CQNqJpdxe27pc)
{
	if(!CQNqJpdxe27pc) return;
	local CQblmLCXJh = CQNqJpdxe27pc.getVar("skill").get_vector(0);
	
	if(onEndCurrentAni_ChangQing_751675335_ATSwordman_Tab.rawin(CQblmLCXJh))
		onEndCurrentAni_ChangQing_751675335_ATSwordman_Tab.rawget(CQblmLCXJh)(CQNqJpdxe27pc);
	
	return;
}

function onTimeEvent_po_ChangQing_751675335_ATSwordman(CQF827eIvohY, CQgBiYkwOMDgTa, CQoNRi15hvc)
{
	if(!CQF827eIvohY) return false;
	local CQ2GDHSKyyXC7 = CQF827eIvohY.getVar("skill").get_vector(0);
	
	if(onTimeEvent_ChangQing_751675335_ATSwordman_Tab.rawin(CQ2GDHSKyyXC7))
		return onTimeEvent_ChangQing_751675335_ATSwordman_Tab.rawget(CQ2GDHSKyyXC7)(CQF827eIvohY, CQgBiYkwOMDgTa, CQoNRi15hvc);
	else 
		return false;
}

function onKeyFrameFlag_po_ChangQing_751675335_ATSwordman(CQmEv5rEXB, CQJwDxTjmc2p)
{
	if (!CQmEv5rEXB) return false;
	local CQkxYtJ2DWue3Q = CQmEv5rEXB.getVar("skill").get_vector(0);
	
	if(onKeyFrameFlag_ChangQing_751675335_ATSwordman_Tab.rawin(CQkxYtJ2DWue3Q))
		return onKeyFrameFlag_ChangQing_751675335_ATSwordman_Tab.rawget(CQkxYtJ2DWue3Q)(CQmEv5rEXB, CQJwDxTjmc2p);
	else
		return false;
}

function onAttack_po_ChangQing_751675335_ATSwordman(CQadVFiG8Cd, CQ5MW3YUEzOg4, CQwH8T8RMs, CQZaOrLNcLHC)
{
	if(!CQadVFiG8Cd) return 0;
	local CQ8rlApuKTnD1m = CQadVFiG8Cd.getVar("skill").get_vector(0);
		
	if(onAttack_ChangQing_751675335_ATSwordman_Tab.rawin(CQ8rlApuKTnD1m))
		onAttack_ChangQing_751675335_ATSwordman_Tab.rawget(CQ8rlApuKTnD1m)(CQadVFiG8Cd, CQ5MW3YUEzOg4, CQwH8T8RMs, CQZaOrLNcLHC);
	
	return 0;
}

function onChangeSkillEffect_po_ChangQing_751675335_ATSwordman(CQWYLMgYgEBGC, CQVRljBBP2, CQY2LQOA4h5W)
{
	if(!CQWYLMgYgEBGC) return;
	local CQSKqOQrnopbKO = CQWYLMgYgEBGC.getVar("skill").get_vector(0);
	
	if(onChangeSkillEffect_ChangQing_751675335_ATSwordman_Tab.rawin(CQSKqOQrnopbKO))
		onChangeSkillEffect_ChangQing_751675335_ATSwordman_Tab.rawget(CQSKqOQrnopbKO)(CQWYLMgYgEBGC, CQVRljBBP2, CQY2LQOA4h5W);
	
	return;
}

function destroy_po_ChangQing_751675335_ATSwordman(CQfI3Bh8CMg)
{
	local CQuWpRNXTvS7L = CQfI3Bh8CMg.getVar("skill").get_vector(0);
	
	if(destroy_ChangQing_751675335_ATSwordman_Tab.rawin(CQuWpRNXTvS7L))
		destroy_ChangQing_751675335_ATSwordman_Tab.rawget(CQuWpRNXTvS7L)(CQfI3Bh8CMg);
	
	return;
}

