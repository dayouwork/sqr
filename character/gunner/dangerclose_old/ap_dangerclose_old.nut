

function sq_AddFunctionName(appendage) {
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_gunner_dangerclose_old");
	appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_gunner_dangerclose_old");
}


function onStart_appendage_gunner_dangerclose_old(appendage) {
	if (!appendage) return;
	local parentObj = appendage.getParent();
	if (!parentObj) {
		appendage.setValid(false);
		return;
	}
	appendage.sq_DeleteEffectFront();
	appendage.sq_AddEffectFront("character/gunner/effect/animation/dangerclose_old/dangerbuff.ani");
	appendage.getVar("jsqq506807329_20230930").clear_ct_vector();
	appendage.getVar("jsqq506807329_20230930").push_ct_vector();
	local jsqq506807329_20230930_clock = appendage.getVar("jsqq506807329_20230930").get_ct_vector(0);
	jsqq506807329_20230930_clock.Reset();
	jsqq506807329_20230930_clock.Start(10000, 0);
}
function onAttackParent_appendage_gunner_dangerclose_old(appendage, realAttacker, damager, boundingBox, isStuck)
{
	if (!appendage || isStuck || !damager) return;
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(appendage.getParent());
	if (!sqrChr) 
	{
		appendage.setValid(false);
		return;
	}
	if (realAttacker.isObjectType(OBJECTTYPE_PASSIVE) && realAttacker.getCollisionObjectIndex() == 24371 && realAttacker.getVar("skill").get_vector(0) == SKILL_GUNNER_DANGERCLOSE_OLD) return;
	local attackInfo = sq_GetCurrentAttackInfo(realAttacker);
	if (!attackInfo || !sqrChr.isMyControlObject()) return;
	local skillLevel = sq_GetSkillLevel(sqrChr, SKILL_GUNNER_DANGERCLOSE_OLD);
	local staticData = sqrChr.sq_GetIntData(SKILL_GUNNER_DANGERCLOSE_OLD, 0);
	local jsqq506807329_20230930_clock = appendage.getVar("jsqq506807329_20230930").get_ct_vector(0);
	if (jsqq506807329_20230930_clock.Get() >= staticData) 
	{
		local levelData = sqrChr.sq_GetLevelData(SKILL_GUNNER_DANGERCLOSE_OLD, 0, skillLevel);
		if (sq_getRandom(0, 1000) <= levelData) 
		{
			jsqq506807329_20230930_clock.Reset();
			jsqq506807329_20230930_clock.Start(10000, 0);

			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(SKILL_GUNNER_DANGERCLOSE_OLD);
				sq_BinaryWriteDword(2);
				sq_BinaryWriteDword(damager.getXPos());
				sq_BinaryWriteDword(damager.getYPos());
				sq_BinaryWriteDword(sqrChr.sq_GetIntData(SKILL_GUNNER_DANGERCLOSE_OLD, 1));
				sq_BinaryWriteDword(sqrChr.sq_GetBonusRateWithPassive(SKILL_GUNNER_DANGERCLOSE_OLD, STATE_GUNNER_DANGERCLOSE_OLD, 2, 1.0));
				sq_BinaryWriteDword(sqrChr.sq_GetBonusRateWithPassive(SKILL_GUNNER_DANGERCLOSE_OLD, STATE_GUNNER_DANGERCLOSE_OLD, 4, 1.0));
				sq_BinaryWriteDword(sqrChr.sq_GetLevelData(SKILL_GUNNER_DANGERCLOSE_OLD, 5, skillLevel));
				sq_BinaryWriteDword(sqrChr.sq_GetLevelData(SKILL_GUNNER_DANGERCLOSE_OLD, 6, skillLevel));
				sq_BinaryWriteDword(sqrChr.sq_GetLevelData(SKILL_GUNNER_DANGERCLOSE_OLD, 7, skillLevel));
				sq_BinaryWriteDword(sqrChr.sq_GetBonusRateWithPassive(SKILL_GUNNER_DANGERCLOSE_OLD, STATE_GUNNER_DANGERCLOSE_OLD, 3, 1.0));
				sq_SendCreatePassiveObjectPacketPos(sqrChr, 24371, 0, sq_GetDistancePos(sqrChr.getXPos(), sqrChr.getDirection(), -350), sqrChr.getYPos(), 800);
			}
		}
	}
}
