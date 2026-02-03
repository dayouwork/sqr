
function setCustomData_po_ChangQing_751675335_ATPriest(CQHHBG9g, CQjJt3ZF8o)
{
	if(!CQHHBG9g) return;
	local CQQs8lEuQ = CQjJt3ZF8o.readDword();
	CQHHBG9g.getVar("skill").clear_vector();
	CQHHBG9g.getVar("skill").push_vector(CQQs8lEuQ);
	
	if(setCustomData_ChangQing_751675335_ATPriest_Tab.rawin(CQQs8lEuQ))
		setCustomData_ChangQing_751675335_ATPriest_Tab.rawget(CQQs8lEuQ)(CQHHBG9g, CQjJt3ZF8o)
	
	return;
}

function setState_po_ChangQing_751675335_ATPriest(CQLrOWnvMRy, CQlYzSfB, CQIRO1CAaB)
{
	if(!CQLrOWnvMRy) return;
	local CQ72zjeWRckd = CQLrOWnvMRy.getVar("skill").get_vector(0);
	
	if(setState_ChangQing_751675335_ATPriest_Tab.rawin(CQ72zjeWRckd))
		setState_ChangQing_751675335_ATPriest_Tab.rawget(CQ72zjeWRckd)(CQLrOWnvMRy, CQlYzSfB, CQIRO1CAaB);
	
	return;
}

function procAppend_po_ChangQing_751675335_ATPriest(CQrLLwk8W)
{
	if(!CQrLLwk8W) return;
	local CQCOQP1XLXv = CQrLLwk8W.getVar("skill").get_vector(0);
	
	if(procAppend_ChangQing_751675335_ATPriest_Tab.rawin(CQCOQP1XLXv))
		procAppend_ChangQing_751675335_ATPriest_Tab.rawget(CQCOQP1XLXv)(CQrLLwk8W);
	
	return;
}

function onEndCurrentAni_po_ChangQing_751675335_ATPriest(CQxt4BSInzCP)
{
	if(!CQxt4BSInzCP) return;
	local CQPbEgrzA = CQxt4BSInzCP.getVar("skill").get_vector(0);
	
	if(onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawin(CQPbEgrzA))
		onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawget(CQPbEgrzA)(CQxt4BSInzCP);
	
	return;
}

function onTimeEvent_po_ChangQing_751675335_ATPriest(CQ9hjqT5TL4, CQt4GsJs, CQBZhCiQBE)
{
	if(!CQ9hjqT5TL4) return false;
	local CQvPGfvjwJA1 = CQ9hjqT5TL4.getVar("skill").get_vector(0);
	
	if(onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawin(CQvPGfvjwJA1))
		return onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawget(CQvPGfvjwJA1)(CQ9hjqT5TL4, CQt4GsJs, CQBZhCiQBE);
	else 
		return false;
}

function onKeyFrameFlag_po_ChangQing_751675335_ATPriest(CQDynn8JH, CQRnMELpdiK)
{
	if (!CQDynn8JH) return false;
	local CQijyLpn = CQDynn8JH.getVar("skill").get_vector(0);
	
	if(onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawin(CQijyLpn))
		return onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawget(CQijyLpn)(CQDynn8JH, CQRnMELpdiK);
	else
		return false;
}

function onAttack_po_ChangQing_751675335_ATPriest(CQ15d8g12R, CQU6AvBFtytw, CQHCciOyZ, CQjSPJQfjca)
{
	if(!CQ15d8g12R) return 0;
	local CQQox6hBSW = CQ15d8g12R.getVar("skill").get_vector(0);
		
	if(onAttack_ChangQing_751675335_ATPriest_Tab.rawin(CQQox6hBSW))
		onAttack_ChangQing_751675335_ATPriest_Tab.rawget(CQQox6hBSW)(CQ15d8g12R, CQU6AvBFtytw, CQHCciOyZ, CQjSPJQfjca);
	
	return 0;
}

function onChangeSkillEffect_po_ChangQing_751675335_ATPriest(CQLqXxNA7XFX, CQlleyycq, CQI86Fx8NsX)
{
	if(!CQLqXxNA7XFX) return;
	local CQ7Ba35X = CQLqXxNA7XFX.getVar("skill").get_vector(0);
	
	if(onChangeSkillEffect_ChangQing_751675335_ATPriest_Tab.rawin(CQ7Ba35X))
		onChangeSkillEffect_ChangQing_751675335_ATPriest_Tab.rawget(CQ7Ba35X)(CQLqXxNA7XFX, CQlleyycq, CQI86Fx8NsX);
	
	return;
}

function destroy_po_ChangQing_751675335_ATPriest(CQrFklHeEk)
{
	local CQCpJrulfpig = CQrFklHeEk.getVar("skill").get_vector(0);
	
	if(destroy_ChangQing_751675335_ATPriest_Tab.rawin(CQCpJrulfpig))
		destroy_ChangQing_751675335_ATPriest_Tab.rawget(CQCpJrulfpig)(CQrFklHeEk);
	
	return;
}
