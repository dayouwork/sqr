
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_thief_chainsawex_hitend")
	appendage.sq_AddFunctionName("proc", "proc_appendage_thief_chainsawex_hitend")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_thief_chainsawex_hitend")
}



function sq_AddEffect(appendage)
{

}



function onStart_appendage_thief_chainsawex_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
	
	als_ani(parentObj, "character/thief/effect/animation/chainsawex/move/windloop_00.ani", 0, 0, parentObj.getObjectHeight() / 2, 0, parentObj.getObjectHeight(), 1, 1, 1.0);
	local timeGap = parentObj.getVar("timeGap").get_vector(0); 
	appendage.getVar().clear_timer_vector();
	appendage.getVar().push_timer_vector();
	local t = appendage.getVar().get_timer_vector(0);
	t.setParameter(timeGap, -1); 
	t.resetInstant(0); 
	local startTime = appendage.getTimer().Get();
	appendage.getVar("StartTime").clear_vector();
	appendage.getVar("StartTime").push_vector(startTime);
}


function proc_appendage_thief_chainsawex_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToActiveObject(parentObj);
	if(!sourceObj || !parentObj || parentObj.isDead())
	{
		appendage.setValid(false);
		RemoveAllAni(parentObj);
		als_ani(parentObj, "character/thief/effect/animation/chainsawex/move/windend_00.ani", 0, 0, parentObj.getObjectHeight() / 2, 0, parentObj.getObjectHeight(), 1, 1, 1.0);
		if(sourceObj)
			sourceObj.getVar("objDestroy").setBool(0, true);
		return;
	}
	local damager = appendage.getParent();
	local hitNumTotal = damager.getVar("hitNumTotal").get_vector(0); 
	local timeGap = damager.getVar("timeGap").get_vector(0);
	local curNumTotal = damager.getVar("curNumTotal").get_vector(0);

	local startTime = appendage.getVar("StartTime").get_vector(0);
	local currentTime = appendage.getTimer().Get();
	if (currentTime - startTime > timeGap) {
		appendage.getVar("StartTime").set_vector(0, currentTime);
	}

	local t = appendage.getVar().get_timer_vector(0);
	if (t) {
		if (curNumTotal < hitNumTotal) {
			local useTime = startTime + t.getEventTerm(); 
			if (t.isOnEvent(useTime) == true) {
				sq_SendHitObjectPacketWithNoStuck(sourceObj, damager, 0, 0, 0);
				damager.getVar("curNumTotal").set_vector(0, curNumTotal += 1);
			}
		}else{
			appendage.setValid(false);
		}
	}
}



function onEnd_appendage_thief_chainsawex_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
	RemoveAllAni(parentObj);
	als_ani(parentObj, "character/thief/effect/animation/chainsawex/move/windend_00.ani", 0, 0, parentObj.getObjectHeight() / 2, 0, parentObj.getObjectHeight(), 1, 1, 1.0);
	if(sourceObj)
		sourceObj.getVar("objDestroy").setBool(0, true);
}
