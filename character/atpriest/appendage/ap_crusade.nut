function sq_AddFunctionName(CQ9NYNO8uN1)
{
	CQ9NYNO8uN1.sq_AddFunctionName("onStart", "onStart_appendage_Crusade")
}


function onStart_appendage_Crusade(CQULgO77mSSb)
{
	if(!CQULgO77mSSb) return;
	if(!CQULgO77mSSb.getParent())
	{
		CQULgO77mSSb.setValid(false);
		return;
	}
	local CQNmVbbZZQDD = CQULgO77mSSb.getSource();
	local CQbTWp9sU = sq_GetCNRDObjectToSQRCharacter(CQNmVbbZZQDD);
	if(!CQbTWp9sU) return;
	return;
	local CQF78KOlS3Z = sq_GetSkillLevel(CQbTWp9sU, SKILL_CRUSADE);
	local CQgVI7Q4 = sq_GetLevelData(CQbTWp9sU,SKILL_CRUSADE, 5, CQF78KOlS3Z);
	
	local CQoFlYhJpG = CQULgO77mSSb.sq_getChangeStatus("Crusade");
	if(!CQoFlYhJpG)
	{
		CQoFlYhJpG = CQULgO77mSSb.sq_AddChangeStatus("Crusade",CQbTWp9sU, CQbTWp9sU, 0, 10, false, CQgVI7Q4 );
	}
	else if(CQoFlYhJpG)
	{
		CQoFlYhJpG.clearParameter();
		CQoFlYhJpG.addParameter(10, false, CQgVI7Q4.tofloat());
	}
}










