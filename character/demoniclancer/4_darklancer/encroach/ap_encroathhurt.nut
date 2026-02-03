
function sq_AddFunctionName(CQFoDqF9)
{
	CQFoDqF9.sq_AddFunctionName("proc", "proc_appendage_EncroachHurt")
	CQFoDqF9.sq_AddFunctionName("onStart", "onStart_appendage_EncroachHurt")
	CQFoDqF9.sq_AddFunctionName("onEnd", "onEnd_appendage_EncroachHurt")
	CQFoDqF9.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EncroachHurt")
	CQFoDqF9.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_EncroachHurt")
}

function getImmuneTypeDamageRate_appendage_EncroachHurt(CQgqvIvCHN, CQolBC8, CQPHahMrPQB)
{
	if (!CQgqvIvCHN) return CQolBC8;

	local CQlUNN8ZXm = CQgqvIvCHN.getParent();
	if (!CQlUNN8ZXm) 
	{
		CQgqvIvCHN.setValid(false);
		return CQolBC8;
	}
	CQolBC8 -= CQgqvIvCHN.getVar("info").getInt(0);
	
	return CQolBC8;
}

function onVaildTimeEnd_appendage_EncroachHurt(CQJFOEbI)
{
	if(!CQJFOEbI) return;

	local CQ5p8Z9 = CQJFOEbI.getParent();
	local CQwEO9Okj = CQJFOEbI.getSource();

	if(!CQwEO9Okj || !CQ5p8Z9) {
		CQJFOEbI.setValid(false);
		return;
	}

}

function proc_appendage_EncroachHurt(CQZelvQKuTH)
{
	if(!CQZelvQKuTH)	return;
	local CQzcLojp = CQZelvQKuTH.getParent();
	if(!CQzcLojp)
	{
		CQZelvQKuTH.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_EncroachHurt(CQOfQKMjqK)
{
	if(!CQOfQKMjqK)	return;
	local CQ8146A = CQOfQKMjqK.getParent();
	
	return;
}

function onEnd_appendage_EncroachHurt(CQWJEceFx)
{
	if(!CQWJEceFx)	return;
	
	local CQVshyknaHp = CQWJEceFx.getParent();
	CQVshyknaHp = sq_GetCNRDObjectToActiveObject(CQVshyknaHp);
	if(!CQVshyknaHp) return;
	
	if(!CQVshyknaHp.isMovablePos(CQVshyknaHp.getXPos(), CQVshyknaHp.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQVshyknaHp,200);
	return;
}
