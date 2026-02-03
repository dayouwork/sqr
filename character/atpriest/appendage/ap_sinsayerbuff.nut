
function sq_AddFunctionName(CQIhVsmUvs)
{
	CQIhVsmUvs.sq_AddFunctionName("proc", "proc_appendage_SinSayerBuff")
	CQIhVsmUvs.sq_AddFunctionName("onStart", "onStart_appendage_SinSayerBuff")
	CQIhVsmUvs.sq_AddFunctionName("onEnd", "onEnd_appendage_SinSayerBuff")
	CQIhVsmUvs.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SinSayerBuff")
}

function onStart_appendage_SinSayerBuff(CQ74WCR2ZZNB)
{
	if(!CQ74WCR2ZZNB)	return;
	local CQrZ8dVGj = CQ74WCR2ZZNB.getParent();
	CQrZ8dVGj = sq_GetCNRDObjectToSQRCharacter(CQrZ8dVGj);
	if(!CQrZ8dVGj)
	{
		CQ74WCR2ZZNB.setValid(false);
		return;
	}
	
	local CQCPInIuuE7 = sq_GetSkillLevel(CQrZ8dVGj, SKILL_SINSAYER);
	local CQcylETR = sq_GetLevelData(CQrZ8dVGj, SKILL_SINSAYER, 5, CQCPInIuuE7)/10;
	local CQAnIL2Nmj = sq_GetLevelData(CQrZ8dVGj, SKILL_SINSAYER, 4, CQCPInIuuE7)/10;

	local CQdjl8DADoDU = CQ74WCR2ZZNB.sq_getChangeStatus("sinsayertar");
	if(!CQdjl8DADoDU)
	{
		CQdjl8DADoDU = CQ74WCR2ZZNB.sq_AddChangeStatus("sinsayertar",CQrZ8dVGj, CQrZ8dVGj, 0, 16, false, CQcylETR );
		CQdjl8DADoDU = CQ74WCR2ZZNB.sq_AddChangeStatus("sinsayertar",CQrZ8dVGj, CQrZ8dVGj, 0, 50, false, CQAnIL2Nmj );
		CQdjl8DADoDU = CQ74WCR2ZZNB.sq_AddChangeStatus("sinsayertar",CQrZ8dVGj, CQrZ8dVGj, 0, 51, false, CQAnIL2Nmj );
	}
	else
	{
		CQdjl8DADoDU.clearParameter();
		CQdjl8DADoDU.addParameter(16, false, CQcylETR.tofloat());
		CQdjl8DADoDU.addParameter(50, false, CQAnIL2Nmj.tofloat());
		CQdjl8DADoDU.addParameter(51, false, CQAnIL2Nmj.tofloat());
	}
	
	return;
}

function onVaildTimeEnd_appendage_SinSayerBuff(CQy5LvWYz)
{
	if(!CQy5LvWYz) return;

	local CQFXqil9 = CQy5LvWYz.getParent();
	local CQgA3J3Cfu = CQy5LvWYz.getSource();

	if(!CQgA3J3Cfu || !CQFXqil9) {
		CQy5LvWYz.setValid(false);
		return;
	}

}

function proc_appendage_SinSayerBuff(CQoSp6prrB2K)
{
	if(!CQoSp6prrB2K)	return;
	local CQ2ihxbzK = CQoSp6prrB2K.getParent();
	if(!CQ2ihxbzK)
	{
		CQoSp6prrB2K.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_SinSayerBuff(CQmmGy9XbWd)
{
	if(!CQmmGy9XbWd)	return;
	
	local CQJlgFZs = CQmmGy9XbWd.getParent();
	CQJlgFZs = sq_GetCNRDObjectToActiveObject(CQJlgFZs);
	if(!CQJlgFZs) return;
	
	return;
}
