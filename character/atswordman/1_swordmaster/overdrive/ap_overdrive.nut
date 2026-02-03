function sq_AddFunctionName(CQlwVTwVXFA8Bw)
{
	CQlwVTwVXFA8Bw.sq_AddFunctionName("onStart", "onStart_appendage_ATOverdrive")
	CQlwVTwVXFA8Bw.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ATOverdrive")
	CQlwVTwVXFA8Bw.sq_AddFunctionName("onEnd", "onEnd_appendage_ATOverdrive")
}

function onStart_appendage_ATOverdrive(CQIeYrjtkMz)
{
	if(!CQIeYrjtkMz)
	{
		return;
	}
	
	CQIeYrjtkMz.sq_AddEffectFront("character/swordman/effect/animation/atoverdrive/overdrive_bufftop.ani");
	CQIeYrjtkMz.sq_AddEffectBack("character/swordman/effect/animation/atoverdrive/overdrive_buffbot.ani");
}

function onVaildTimeEnd_appendage_ATOverdrive(CQ6cVAMcDbK2)
{
	if(!CQ6cVAMcDbK2) return;
	local CQefWMA88SmLX3 = CQ6cVAMcDbK2.getParent();
	if(!CQefWMA88SmLX3)
	{
		CQ6cVAMcDbK2.setValid(false);
		return;
	}
	CQ6cVAMcDbK2.sq_DeleteEffectFront();
	CQ6cVAMcDbK2.sq_DeleteEffectBack();
}

function onEnd_appendage_ATOverdrive(CQX18jeOQ9M)
{
	if(!CQX18jeOQ9M) return;
	local CQxJIQ5eMctuA = CQX18jeOQ9M.getParent();
	if(!CQxJIQ5eMctuA)
	{
		CQX18jeOQ9M.setValid(false);
		return;
	}
	CQX18jeOQ9M.sq_DeleteEffectFront();
	CQX18jeOQ9M.sq_DeleteEffectBack();

}