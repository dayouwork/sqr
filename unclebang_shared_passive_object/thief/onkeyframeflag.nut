//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////

function onKeyFrameFlag_po_thief_shared_rogue(obj, flagIndex) {
	if (!obj) return false;

	local type = obj.getVar("type").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local pAni = obj.getCurrentAnimation();

	switch (type) {
	}
	return true;
}