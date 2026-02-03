
function checkExecutableSkill_ThirdRib(CQptG4kzQ)
{
	if (!CQptG4kzQ) return false;
	local CQ3bnz2ZGqr = CQptG4kzQ.sq_IsUseSkill(SKILL_THIRDRIB);
	
	if (CQ3bnz2ZGqr)
	{
		CQptG4kzQ.sq_IntVectClear();
		CQptG4kzQ.sq_IntVectPush(IsOnDepravitySevenSins(CQptG4kzQ) ? 1:0);
		CQptG4kzQ.sq_AddSetStatePacket(STATE_THIRDRIB, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ThirdRib(CQqhMtis)
{
	if (!CQqhMtis) return false;
	return true;
}

function onEndCurrentAni_ThirdRib(CQK4uDYQsg)
{
	if(!CQK4uDYQsg) return;
	if(!CQK4uDYQsg.isMyControlObject()) return;
	local CQTZf2742ng2 = CQK4uDYQsg.getSkillSubState();
	switch(CQTZf2742ng2)
	{
	case 3:
		if(IsOnDepravitySevenSins(CQK4uDYQsg))
			CQK4uDYQsg.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQK4uDYQsg.sq_IntVectClear();
			CQK4uDYQsg.sq_IntVectPush(4);
			CQK4uDYQsg.sq_AddSetStatePacket(STATE_THIRDRIB, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 4:
		CQK4uDYQsg.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQK4uDYQsg.sq_IntVectClear();
		CQK4uDYQsg.sq_IntVectPush(CQTZf2742ng2 + 1);
		CQK4uDYQsg.sq_AddSetStatePacket(STATE_THIRDRIB, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_ThirdRib(CQsPAkKJt, CQ6yceopZfx, CQenAAvj)
{
	if(!CQsPAkKJt) return;
	if(CQ6yceopZfx != SKILL_THIRDRIB) return;
	local CQXjcNV1SS = CQenAAvj.readDword();
	CQsPAkKJt.sq_SetCurrentAttackInfo(ATK_THIRDRIBFINSH);
	CQsPAkKJt.sq_SetCurrentAttackBonusRate(CQXjcNV1SS);
}

function onKeyFrameFlag_ThirdRib(CQx5XhIo791z, CQPXeQqnp)
{
	if (!CQx5XhIo791z) return false;
	local CQ9C6IhfBZ8 = sq_GetSkillLevel(CQx5XhIo791z, SKILL_THIRDRIB);
	local CQtSsVND = CQx5XhIo791z.getSkillSubState();
	local CQBiTfPyHw = CQx5XhIo791z.getVar("speedrate").getFloat(0);		
	switch(CQPXeQqnp)
	{
	case 402:
		if(CQx5XhIo791z.isMyControlObject() && CQtSsVND == 3)
		{
			local CQvqJUzcfKGD = CQx5XhIo791z.getVar("flashobj").getObject(0);
			if(CQvqJUzcfKGD)
			{
				local CQDlka4Vr = sq_GetCNRDObjectToFlashScreen(CQvqJUzcfKGD);
				if(CQDlka4Vr)
					CQDlka4Vr.fadeOut();
			}
			sq_flashScreen(CQx5XhIo791z,0, 80, 0, 127, sq_RGB(255, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQx5XhIo791z, 4, 80);
		}
		return true;
	case 403:
		if(CQx5XhIo791z.isMyControlObject())
		{
			sq_flashScreen(CQx5XhIo791z,0, 80, 0, 127, sq_RGB(255, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQx5XhIo791z, 2, 60);
		}
		return true;
	case 404:
		if(CQx5XhIo791z.isMyControlObject())
			sq_SetMyShake(CQx5XhIo791z, 1, 40);
		return true;
	case 406:
		if(CQtSsVND == 1)	
		{
			local CQf8JZGP3q = sq_AddDrawOnlyAniFromParent(CQx5XhIo791z, "character/priest/effect/animation/atthirdrib/thirdrib_c_bg_eff_all01.ani", -1,0 , 0);
			CQf8JZGP3q.getCurrentAnimation().setSpeedRate(100.0*CQBiTfPyHw);
			if(CQx5XhIo791z.isMyControlObject())
			{
				local CQuBm9yrbHeY = CQx5XhIo791z.getVar("flashobj");
				local CQvqJUzcfKGD = sq_flashScreen(CQx5XhIo791z,0,10000,240,250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				CQuBm9yrbHeY.setObject(0,CQvqJUzcfKGD);
				sq_flashScreen(CQx5XhIo791z,0, 80, 0, 250, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			}
		}
		return true;
	}
	return true;
}

function onProcCon_ThirdRib(CQhpio5Zkno)
{
	if(!CQhpio5Zkno) return;
	local CQpQRKEsiF = CQhpio5Zkno.getSkillSubState();
	if(CQpQRKEsiF == 2)
	{
		if(CQhpio5Zkno.sq_GetIntData(SKILL_THIRDRIB, 4) != 0)	
		{
			sq_SetKeyxEnable(CQhpio5Zkno, E_JUMP_COMMAND, true);
			if(sq_IsEnterCommand(CQhpio5Zkno, E_JUMP_COMMAND))
			{
				CQhpio5Zkno.sq_IntVectClear();
				CQhpio5Zkno.sq_IntVectPush(3);
				CQhpio5Zkno.sq_AddSetStatePacket(STATE_THIRDRIB, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
		local CQ3zD7UT8fAD = CQhpio5Zkno.getVar("speedrate").getFloat(0);		
		local CQq9vcf4Q = CQhpio5Zkno.sq_GetStateTimer();
		if(CQq9vcf4Q > CQhpio5Zkno.sq_GetIntData(SKILL_THIRDRIB, 8))
		{
			CQhpio5Zkno.sq_IntVectClear();
			CQhpio5Zkno.sq_IntVectPush(3);
			CQhpio5Zkno.sq_AddSetStatePacket(STATE_THIRDRIB, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}
