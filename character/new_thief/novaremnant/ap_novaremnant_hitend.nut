


function sq_AddFunctionName(appendage) {
	appendage.sq_AddFunctionName("proc", "proc_appendage_thief_novaremnant_hitend");
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_thief_novaremnant_hitend");
}





function onEnd_appendage_thief_novaremnant_hitend(appendage) {
	if (!appendage) return;
	local parentObj = appendage.getParent();
	if (!parentObj) {
		appendage.setValid(false);
		return;
	}
	sq_SimpleMoveToNearMovablePos(parentObj, 200);
}


function proc_appendage_thief_novaremnant_hitend(appendage) {
	if (!appendage) return;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if (!parentObj || !sourceObj || sourceObj.getState() != 222) {
		appendage.setValid(false);
		return;
	}
	local sq_var = appendage.getVar();
	if (sq_var.size_vector() <= 0) {
		local aniFrameIndex = sq_GetAnimationFrameIndex(sourceObj.getCurrentAnimation());
		if (aniFrameIndex >= 5) {
			appendage.getVar().clear_vector();
			appendage.getVar().push_vector(parentObj.getXPos());
			appendage.getVar().push_vector(parentObj.getYPos());
			appendage.getVar().push_vector(parentObj.getZPos());
		}
		return;
	}
	local currentAni = sourceObj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(currentAni) - currentAni.getDelaySum(0, 4);
	local delay = currentAni.getDelaySum(5, 7);

	local movePos = sq_GetUniformVelocity(sq_var.get_vector(0), sq_GetDistancePos(sourceObj.getXPos(), sourceObj.getDirection(), 120), currentT, delay);
	local movePos1 = sq_GetUniformVelocity(sq_var.get_vector(1), sourceObj.getYPos(), currentT, delay);
	sq_setCurrentAxisPos(parentObj, 0, movePos);
	sq_setCurrentAxisPos(parentObj, 1, movePos1);
	local customData = sq_var.get_vector(2) * sq_SinTable(sq_GetUniformVelocity(90, 180, currentT, delay));
	if (customData >= 10) sq_setCurrentAxisPos(parentObj, 2, customData.tointeger());
	if (currentT >= delay) appendage.setValid(false);
}


