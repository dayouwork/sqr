
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_CommonInfoTips")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_CommonInfoTips")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_CommonInfoTips")
	appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_CommonInfoTips")
	appendage.sq_AddFunctionName("onSetHp", "onSetHp_appendage_CommonInfoTips")
}

function onStart_appendage_CommonInfoTips(appendage) {
	if (!appendage) return;
	local obj = appendage.getParent();
	obj = sq_GetCNRDObjectToActiveObject(obj);
	if (!obj) return;
	appendage.getVar().clear_timer_vector();
	appendage.getVar().push_timer_vector();
	local t = appendage.getVar().get_timer_vector(0);
	t.setParameter(20, -1);
	t.resetInstant(0);
	t.setEventOnStart(true);
}

