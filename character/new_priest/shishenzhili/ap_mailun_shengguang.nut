function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_mailun_shengguang")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_mailun_shengguang")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_mailun_shengguang")
}

function sq_AddEffect(appendage)
{
}

function proc_appendage_mailun_shengguang(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	local isAppendApd = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/shishenzhili/ap_mailun_lieyan.nut");
	if(isAppendApd)
	{
		appendage.setValid(false);
		return;
	}
}

function onStart_appendage_mailun_shengguang(appendage)
{
	if(!appendage) return;
	appendage.sq_DeleteEffectFront();//ani
	appendage.sq_AddEffectFront("sqr/character/new_priest/shishenzhili/light/loopyellow_yellow_f.ani");
	local obj = appendage.getParent();
}

function onEnd_appendage_mailun_shengguang(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
}
