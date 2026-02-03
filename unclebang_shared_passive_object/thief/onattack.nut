//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////

function onAttack_po_thief_shared_rogue(obj, damager, boundingBox, isStuck) {
	if (!obj) return;

	local type = obj.getVar("type").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());

	switch (type) {
	case 1:
		switch (id) {
			case 0:
				THals_ani(damager, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricaneknife/knifehit.ani", 0, 0, damager.getZPos() + sq_GetCenterZPos(boundingBox), 100, 1.0, 0, 1, 0);
				break;
			case 9:
				if (!CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/thief/1_rogue/chainsawex/ap_chainsawex.nut")) {
					local hitNum = obj.getVar("hitNum").get_vector(0);
					local timeGap = obj.getVar("timeGap").get_vector(0);
					damager.getVar("timeGap").clear_vector();
					damager.getVar("timeGap").push_vector(timeGap);
					damager.getVar("hitNumTotal").clear_vector();
					damager.getVar("hitNumTotal").push_vector(hitNum);
					damager.getVar("curNumTotal").clear_vector();
					damager.getVar("curNumTotal").push_vector(0);
					CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 76, true, "character/thief/1_rogue/chainsawex/ap_chainsawex.nut", true);
				}
				break;
			case 11:
				local subType= obj.getVar("subType").get_vector(0);
				if (isStuck || !damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
				if (sq_IsHoldable(obj, damager) && sq_IsGrabable(obj, damager) && !sq_IsFixture(damager)){
					if (parentChr && subType==10 && !CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/thief/1_rogue/vanishingillusion/ap_vanishingillusion.nut")) {
						local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, parentChr, SKILL_THIEF_VANISHINGILLUSION, true, "character/thief/1_rogue/vanishingillusion/ap_vanishingillusion.nut", true);
						sq_HoldAndDelayDie(damager, parentChr, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, appendage);
						sq_MoveToAppendage(damager, parentChr, parentChr, 0, 0, 0, 5, true, appendage);
						parentChr.getVar("defaultCatch").setBool(0,true);
					}
				}
				else if (!CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/thief/1_rogue/vanishingillusion/ap_vanishingillusion.nut")) {
					local appendage =CNSquirrelAppendage.sq_AppendAppendage(damager, parentChr, SKILL_THIEF_VANISHINGILLUSION, true, "character/thief/1_rogue/vanishingillusion/ap_vanishingillusion.nut", true);
				}
				break;
		}
		break;
	}
}