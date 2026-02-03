function sq_AddFunctionName(CQM3TG26Z49A)
{
	CQM3TG26Z49A.sq_AddFunctionName("onStart", "onStart_appendage_Aria")
}


function onStart_appendage_Aria(CQvxdJQm3)
{
	if(!CQvxdJQm3) return;
	if(!CQvxdJQm3.getParent())
	{
		CQvxdJQm3.setValid(false);
		return;
	}
	local CQpkIjMHwe3s = CQvxdJQm3.getSource();
	local CQXcyBbH = sq_GetCNRDObjectToSQRCharacter(CQpkIjMHwe3s);
	if(!CQXcyBbH) return;
	return;
	local CQQOlEEo = sq_GetSkillLevel(CQXcyBbH, SKILL_ARIA);
	local CQLtLZnncR = sq_GetLevelData(CQXcyBbH,SKILL_ARIA, 0, CQQOlEEo);
	
	local CQlbl8MMabCj = CQvxdJQm3.sq_getChangeStatus("Aria");
	if(!CQlbl8MMabCj)
	{
		CQlbl8MMabCj = CQvxdJQm3.sq_AddChangeStatus("Aria",CQXcyBbH, CQXcyBbH, 0, 1, false, CQLtLZnncR );
	}
	else if(CQlbl8MMabCj)
	{
		CQlbl8MMabCj.clearParameter();
		CQlbl8MMabCj.addParameter(1, false, CQLtLZnncR.tofloat());
	}
}


