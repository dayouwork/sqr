
function sq_AddFunctionName(appendage) {
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_tombstoneex")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_tombstoneex")
}

function onStart_appendage_tombstoneex(appendage)
{
	if(!appendage) {
		return;
	}
	
	local obj = appendage.getParent();
	local x = obj.getXPos();
    local y = obj.getYPos();
    if (obj.getDirection() == ENUM_DIRECTION_RIGHT) {
		x = x + 0;
	} else {
		x = x - 0;
	}
	sq_SendCreatePassiveObjectPacketPos( obj, 90010010, 0, x, y, 0);
}


function onEnd_appendage_tombstoneex(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
}