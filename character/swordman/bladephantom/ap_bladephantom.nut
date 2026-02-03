
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("drawAppend", "drawAppend_appendage_bladephantom")
}

function drawAppend_appendage_bladephantom(appendage, isOver, x, y, isFlip)
{
	if(!appendage) return;
	if(appendage.getVar("state").size_vector() <= 0)
	{
		appendage.getVar("state").clear_vector();
		appendage.getVar("state").push_vector(1);
		appendage.getVar("state").push_vector(1);
		appendage.getVar("state").push_vector(1);
		appendage.getVar("state").push_vector(1);
		return;
	}
	if(!isOver) return;
	local parentObj = appendage.getParent();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local skill_level = sq_GetSkillLevel(sqrChr, SKILL_SWORDMAN_BLADEPHANTOM);
	local RangePx = sq_GetLevelData(sqrChr, SKILL_SWORDMAN_BLADEPHANTOM, 5, skill_level);
	local Delay =  sq_GetLevelData(sqrChr, SKILL_SWORDMAN_BLADEPHANTOM, 4, skill_level);
	if(!parentObj || appendage.getTimer().Get() >= Delay + 5000)
	{
		appendage.setValid(false);
		return;
	}
	local Px = 240;
	local SizeRate = RangePx.tofloat() / Px.tofloat();
	local state = appendage.getVar("state").get_vector(0);
	local state1 = appendage.getVar("state").get_vector(1);
	local ani = null;
	local ani1 = null;
	switch(state)
	{
		case 1:
			ani = appendage.getVar().GetAnimationMap("mist_start", "passiveobject/skillre/swordman/animation/bladephantom/mist_start.ani");
			break;
		case 2:
			ani = appendage.getVar().GetAnimationMap("mist_loop", "passiveobject/skillre/swordman/animation/bladephantom/mist_loop.ani");
			break;
		case 3:
			ani = appendage.getVar().GetAnimationMap("mist_end", "passiveobject/skillre/swordman/animation/bladephantom/mist_end.ani");
			break;
	}
	if(ani != null)
	{
		local Time = appendage.getTimer().Get();
		if(state == 2 && Time >= Delay + 2000)
		{
			appendage.getVar("state").set_vector(0, state + 1);
			return;
		}
		else if(sq_IsEnd(ani))
		{
			appendage.getVar("state").set_vector(0, state + 1);
			return;
		}
		ani.setImageRateFromOriginal(SizeRate, SizeRate);
		sq_AnimationProc(ani);
		sq_drawCurrentFrame(ani, x, y, false);
	}
	switch(state1)
	{
		case 1:
			ani1 = appendage.getVar().GetAnimationMap("bladephantom_ghost_talisman_start_bladephantom_ghost_talisman", "passiveobject/skillre/swordman/animation/bladephantom/bladephantom_talisman/bladephantom_ghost_talisman_start_bladephantom_ghost_talisman.ani");
			break;
		case 2:
			ani1 = appendage.getVar().GetAnimationMap("bladephantom_bladephantom_ghost_loop_talisman", "passiveobject/skillre/swordman/animation/bladephantom/bladephantom_talisman/bladephantom_bladephantom_ghost_loop_talisman.ani");
			break;
		case 3:
			ani1 = appendage.getVar().GetAnimationMap("bladephantom_bladephantom_ghost_end_talisman", "passiveobject/skillre/swordman/animation/bladephantom/bladephantom_talisman/bladephantom_bladephantom_ghost_end_talisman.ani");
			break;
	}
	if(ani1 != null)
	{
		local Time = appendage.getTimer().Get();
		if(state1 == 2 && Time >= Delay)
		{
			appendage.getVar("state").set_vector(1, state1 + 1);
			return;
		}
		else if(sq_IsEnd(ani1))
		{
			appendage.getVar("state").set_vector(1, state1 + 1);
			return;
		}
		if(parentObj.getDirection() == ENUM_DIRECTION_LEFT)
			ani1.setImageRateFromOriginal(-1.0, 1.0);
		else
			ani1.setImageRateFromOriginal(1.0, 1.0);
		sq_AnimationProc(ani1);
		sq_drawCurrentFrame(ani1, sq_GetDistancePos(x, parentObj.getDirection(), -80), y - 90, false);
	}
}