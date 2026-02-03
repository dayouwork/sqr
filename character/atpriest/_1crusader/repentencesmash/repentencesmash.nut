
function checkExecutableSkill_RepentenceSmash(CQWocegC8)
{
	if (!CQWocegC8) return false;
	local CQVqCABWQwT = CQWocegC8.sq_IsUseSkill(SKILL_REPENTENCESMASH);
	
	if (CQVqCABWQwT)
	{
		CQWocegC8.sq_IntVectClear();
		CQWocegC8.sq_IntVectPush(0);
		CQWocegC8.sq_AddSetStatePacket(STATE_REPENTENCESMASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RepentenceSmash(CQYQrNOx)
{
	if (!CQYQrNOx) return false;
	return true;
}


function onEndCurrentAni_RepentenceSmash(CQSzChQ6xj)
{
	if(!CQSzChQ6xj) return;
	if(!CQSzChQ6xj.isMyControlObject()) return;
	local CQf9rQ3IapBv = CQSzChQ6xj.getSkillSubState();
	switch(CQf9rQ3IapBv)
	{
	case 3:
		CQSzChQ6xj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQSzChQ6xj.sq_IntVectClear();
		CQSzChQ6xj.sq_IntVectPush(CQf9rQ3IapBv + 1);
		CQSzChQ6xj.sq_AddSetStatePacket(STATE_REPENTENCESMASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_RepentenceSmash(CQuN6IFw1, CQMGsVtkWg6, CQnETRzK)
{
	if(!CQuN6IFw1) return;
	if(CQMGsVtkWg6 != SKILL_REPENTENCESMASH) return;
	local CQGwKU4EhN = CQnETRzK.readDword();
	
}

function onKeyFrameFlag_RepentenceSmash(CQhxmaGmAfSE, CQpf2Xn26)
{
	if (!CQhxmaGmAfSE) return false;
	local CQ21m9dGoVZ = sq_GetSkillLevel(CQhxmaGmAfSE, SKILL_REPENTENCESMASH);
	switch(CQpf2Xn26)
	{
	case 401:
		if(CQhxmaGmAfSE.isMyControlObject() && CQhxmaGmAfSE.getSkillSubState() == 1)
			sq_SetMyShake(CQhxmaGmAfSE, 12, 100);
		return true;
	case 402:
		if(CQhxmaGmAfSE.isMyControlObject() && CQhxmaGmAfSE.getSkillSubState() == 2)
			sq_flashScreen(CQhxmaGmAfSE,0, 200, 200, 127, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 1:
		if(CQhxmaGmAfSE.isMyControlObject())
		{
			sq_flashScreen(CQhxmaGmAfSE,0, 80, 0, 89, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQhxmaGmAfSE, 15, 300);
		}
		return true;
	}
	return true;
}

function po_setCustomData_RepentenceSmash(CQmJ2bXiB9qh, CQJsooaRz)
{
    local CQkrRKUNGZy = sq_GetCustomAttackInfo(CQmJ2bXiB9qh, 10);
    sq_SetCurrentAttackPower(CQkrRKUNGZy, CQJsooaRz.readDword());
    sq_SetCurrentAttackInfo(CQmJ2bXiB9qh, CQkrRKUNGZy);
	setCurrentAnimationFromCutomIndex(CQmJ2bXiB9qh, 14);
	changeObjectAnimationSize(CQmJ2bXiB9qh, CQJsooaRz.readDword()*0.01);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_REPENTENCESMASH, po_setCustomData_RepentenceSmash);


function po_onEndCurrentAni_RepentenceSmash(CQaYD7fu)
{
    if(CQaYD7fu.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQaYD7fu);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_REPENTENCESMASH, po_onEndCurrentAni_RepentenceSmash);
