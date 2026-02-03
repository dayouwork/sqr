
function sq_AddFunctionName(CQUbDeBArDH)
{
	CQUbDeBArDH.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ImmobilityMagicLine")
	CQUbDeBArDH.sq_AddFunctionName("proc", "proc_appendage_ImmobilityMagicLine")
	CQUbDeBArDH.sq_AddFunctionName("onStart", "onStart_appendage_ImmobilityMagicLine")
	CQUbDeBArDH.sq_AddFunctionName("onEnd", "onEnd_appendage_ImmobilityMagicLine")
	CQUbDeBArDH.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ImmobilityMagicLine")
}

function onVaildTimeEnd_appendage_ImmobilityMagicLine(CQHhYAOW)
{
	if(!CQHhYAOW) return;

	local CQjkVMQ9bY = CQHhYAOW.getParent();
	local CQE6WhjXPPrI = CQHhYAOW.getSource();

	if(!CQE6WhjXPPrI || !CQjkVMQ9bY) {
		CQHhYAOW.setValid(false);
		return;
	}

}

function proc_appendage_ImmobilityMagicLine(CQ4C8EGIk)
{
	if(!CQ4C8EGIk)	return;
	local CQQSOLyzieE = CQ4C8EGIk.getParent();
	local CQLi78x5 = CQ4C8EGIk.getSource()
	if(!CQQSOLyzieE || !CQLi78x5)
	{
		CQ4C8EGIk.setValid(false);
		return;
	}
	local CQlmIv5Kq5 = CQ4C8EGIk.getVar("info").get_vector(0);	
	local CQITliHQFQxf = CQ4C8EGIk.getVar("info").get_vector(1);	
	local CQ77LJuj9 = CQ4C8EGIk.getVar("info").get_vector(2);	
	local CQrVQ6dJa3q = fabs(CQlmIv5Kq5 - CQQSOLyzieE.getXPos());		
	local CQCD3xXp = fabs(CQlmIv5Kq5 - CQQSOLyzieE.getYPos());		
	local CQdopyaUYG = CQ4C8EGIk.getVar("in").getBool(0);	
	
	local CQyqhGm1L = CQ4C8EGIk.getVar("lastinfo").getInt(0);
	local CQNlp3RFhbI = CQ4C8EGIk.getVar("lastinfo").getInt(1);
	if(CQdopyaUYG)	
	{
		if(CQrVQ6dJa3q > CQ77LJuj9 || CQCD3xXp > CQ77LJuj9/4)
		{
			sq_SetCurrentPos(CQQSOLyzieE, CQyqhGm1L, CQNlp3RFhbI, CQQSOLyzieE.getZPos());
		}
		else
		{
			CQ4C8EGIk.getVar("lastinfo").setInt(0, CQQSOLyzieE.getXPos());
			CQ4C8EGIk.getVar("lastinfo").setInt(1, CQQSOLyzieE.getYPos());
		}
	}
	else		
	{
		if(CQrVQ6dJa3q < CQ77LJuj9 && CQCD3xXp < CQ77LJuj9/4)
			sq_SetCurrentPos(CQQSOLyzieE, CQyqhGm1L, CQNlp3RFhbI, CQQSOLyzieE.getZPos());
		else
		{
			CQ4C8EGIk.getVar("lastinfo").setInt(0, CQQSOLyzieE.getXPos());
			CQ4C8EGIk.getVar("lastinfo").setInt(1, CQQSOLyzieE.getYPos());
		}
	}
	return;
}

function onStart_appendage_ImmobilityMagicLine(CQb8hlVu)
{
	if(!CQb8hlVu)	return;
	local CQFNFrrf6d = CQb8hlVu.getParent();
	
	return;
}

function onEnd_appendage_ImmobilityMagicLine(CQRGbSTBmYvZ)
{
	if(!CQRGbSTBmYvZ)	return;
	
	local CQiEN12A = CQRGbSTBmYvZ.getParent();
	CQiEN12A = sq_GetCNRDObjectToActiveObject(CQiEN12A);
	if(!CQiEN12A) return;
	
	if(!CQiEN12A.isMovablePos(CQiEN12A.getXPos(), CQiEN12A.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQiEN12A,200);
	return;
}

function drawAppend_appendage_ImmobilityMagicLine(CQ1ayjDcl7, CQUe9wW8pe4Q, CQHcPPlXd, CQjf9B3ee5f, CQE1Pgpl)
{
	if(!CQ1ayjDcl7) return;
	local CQ4JxmbZvJ = CQ1ayjDcl7.getParent();
	if(!CQ4JxmbZvJ)
	{
		CQ1ayjDcl7.setValid(false);
		return;
	}
	
	return;
}
