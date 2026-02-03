function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_mailun_lieyan")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_mailun_lieyan")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_mailun_lieyan")
}

function sq_AddEffect(appendage)
{
}

function proc_appendage_mailun_lieyan(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	local isAppendApd = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/shishenzhili/ap_mailun_shengguang.nut");
	if(isAppendApd)
	{
		appendage.setValid(false);
		return;
	}
}

function onStart_appendage_mailun_lieyan(appendage)
{
	if(!appendage) return;
	appendage.sq_DeleteEffectFront();//ani
	appendage.sq_AddEffectFront("sqr/character/new_priest/shishenzhili/fire/loopred_red_f.ani");
	local obj = appendage.getParent();
}

function onEnd_appendage_mailun_lieyan(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
}
