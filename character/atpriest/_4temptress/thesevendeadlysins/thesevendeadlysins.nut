
function checkExecutableSkill_TheSevenDeadlySins(CQWWWTdmWyZ)
{
	if (!CQWWWTdmWyZ) return false;
	local CQ58J261WW = CQWWWTdmWyZ.sq_IsUseSkill(SKILL_THESEVENDEADLYSINS);
	
	if (CQ58J261WW)
	{
		CreateBuffCutin_ATPriest(CQWWWTdmWyZ,"etc/ultimateskillani/atpriest_mistress_buff_neo.ani");
		CQWWWTdmWyZ.sq_IntVectClear();
		CQWWWTdmWyZ.sq_IntVectPush(0);
		CQWWWTdmWyZ.sq_AddSetStatePacket(STATE_THESEVENDEADLYSINS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_TheSevenDeadlySins(CQpenItFfh6M)
{
	if (!CQpenItFfh6M) return false;
	return true;
}

function onEndCurrentAni_TheSevenDeadlySins(CQ3cMV8br)
{
	if(!CQ3cMV8br) return;
	if(!CQ3cMV8br.isMyControlObject()) return;
	CQ3cMV8br.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onEndState_TheSevenDeadlySins(CQqYuRLfKMg, CQKRdUpB)
{
	if(!CQqYuRLfKMg) return;
	local CQT2AabyPy = CQqYuRLfKMg.getSkillSubState();
	sq_EndDrawCastGauge(CQqYuRLfKMg);
	destroyObjectByVar(CQqYuRLfKMg, "SevenDeadlySinsUi");
	CQqYuRLfKMg.getVar("SevenDeadlySinsBool").setBool(0, false);
}

function onChangeSkillEffect_TheSevenDeadlySins(CQsKcX9c5VZl, CQ6IA9ZVi, CQxWxbQP)
{
	if(!CQsKcX9c5VZl) return;
	if(CQ6IA9ZVi != SKILL_THESEVENDEADLYSINS) return;
	ThesevenDeadlySins_RemoveAppends(CQsKcX9c5VZl);	
	
	if(!CQsKcX9c5VZl.isMyControlObject()) return;
	CQsKcX9c5VZl.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_TheSevenDeadlySins(CQPvXpjeqX)
{
	if(!CQPvXpjeqX) return;
	local CQ9geKM7Fl9Z = CQPvXpjeqX.getSkillSubState();
	sq_SetKeyxEnable(CQPvXpjeqX, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQPvXpjeqX, E_JUMP_COMMAND))
		CQPvXpjeqX.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
	if(CQ9geKM7Fl9Z == 0)
	{
		sq_SetKeyxEnable(CQPvXpjeqX, E_JUMP_COMMAND, true);
		sq_SetKeyxEnable(CQPvXpjeqX, E_BUFF_COMMAND, true);
		if(sq_IsEnterCommand(CQPvXpjeqX, E_BUFF_COMMAND) || sq_IsEnterCommand(CQPvXpjeqX, E_JUMP_COMMAND))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQPvXpjeqX, SKILL_THESEVENDEADLYSINS);
		}
		
		if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL))
		{
			CQPvXpjeqX.sq_IntVectClear();
			CQPvXpjeqX.sq_IntVectPush(1);
			CQPvXpjeqX.sq_IntVectPush(0);
			CQPvXpjeqX.sq_AddSetStatePacket(STATE_THESEVENDEADLYSINS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL))
		{
			CQPvXpjeqX.sq_IntVectClear();
			CQPvXpjeqX.sq_IntVectPush(1);
			CQPvXpjeqX.sq_IntVectPush(1);
			CQPvXpjeqX.sq_AddSetStatePacket(STATE_THESEVENDEADLYSINS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_LEFT, ENUM_SUBKEY_TYPE_ALL))
		{
			CQPvXpjeqX.sq_IntVectClear();
			CQPvXpjeqX.sq_IntVectPush(1);
			CQPvXpjeqX.sq_IntVectPush(2);
			CQPvXpjeqX.sq_AddSetStatePacket(STATE_THESEVENDEADLYSINS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_RIGHT, ENUM_SUBKEY_TYPE_ALL))
		{
			CQPvXpjeqX.sq_IntVectClear();
			CQPvXpjeqX.sq_IntVectPush(1);
			CQPvXpjeqX.sq_IntVectPush(3);
			CQPvXpjeqX.sq_AddSetStatePacket(STATE_THESEVENDEADLYSINS, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}
