
function checkExecutableSkill_DualWeapon(CQwhYeGzmoJ)
{
	if (!CQwhYeGzmoJ) return false;
	local CQZ4VAbZBGUio = CQwhYeGzmoJ.sq_IsUseSkill(SKILL_DUALWEAPON);
	
	if (CQZ4VAbZBGUio)
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(0);
		sq_SendChangeSkillEffectPacket(CQwhYeGzmoJ, SKILL_DUALWEAPON);
		return true;
	}
	return false;
}

function checkCommandEnable_DualWeapon(CQzZcN9szg)
{
	if (!CQzZcN9szg) return false;
	return true;
}

function procSkill_DualWeapon(CQOXChZQEuWz)
{
	if(sq_GetSkillLevel(CQOXChZQEuWz, SKILL_DUALWEAPON) > 0 && CQOXChZQEuWz.isMyControlObject() && !CNSquirrelAppendage.sq_IsAppendAppendage(CQOXChZQEuWz, "character/atswordman/4_vegabond/dualweapon/ap_dualweapon.nut"))	
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_SendChangeSkillEffectPacket(CQOXChZQEuWz, SKILL_DUALWEAPON);
	}
}
