
function sq_AddFunctionName(CQXdnlGly3a)
{
	CQXdnlGly3a.sq_AddFunctionName("drawAppend", "drawAppend_appendage_HolyFlameTarget")
	CQXdnlGly3a.sq_AddFunctionName("proc", "proc_appendage_HolyFlameTarget")
	CQXdnlGly3a.sq_AddFunctionName("onStart", "onStart_appendage_HolyFlameTarget")
	CQXdnlGly3a.sq_AddFunctionName("onEnd", "onEnd_appendage_HolyFlameTarget")
	CQXdnlGly3a.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HolyFlameTarget")
	CQXdnlGly3a.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_HolyFlameTarget")

}

function getImmuneTypeDamageRate_appendage_HolyFlameTarget(CQxMNWyZ, CQPHyD9aUp, CQ9ad1ZqS1cD)
{
	if (!CQxMNWyZ)
		return CQPHyD9aUp;
	if(!CQxMNWyZ.getParent())
	{
		CQxMNWyZ.setValid(false);
		return;
	}
	
	local CQteAkE4l = CQxMNWyZ.getVar("info").get_vector(4);	

	
	return CQPHyD9aUp + CQteAkE4l;
}

function appendage_onStart_HolyFlameTarget(CQBccenHpuQ)
{
	local CQvYPPfo = CQBccenHpuQ.getParent();
	local CQDRxNCheY = CQBccenHpuQ.getSource();
	CQDRxNCheY = sq_GetCNRDObjectToSQRCharacter(CQDRxNCheY);
	if(!CQvYPPfo || !CQDRxNCheY)
	{
		CQBccenHpuQ.setValid(false);
		return;
	}
	if(CQDRxNCheY && CQvYPPfo && !CQDRxNCheY.getVar("HolyFlameobject").is_obj_vector(CQvYPPfo))
		CQDRxNCheY.getVar("HolyFlameobject").push_obj_vector(CQvYPPfo);				
}

function onEnd_appendage_HolyFlameTarget(CQR2Xge1JPx4)
{
	if(!CQR2Xge1JPx4)	return;
	destroyObjectByVar(CQR2Xge1JPx4, "ani");
	
	local CQiKeqkiv = CQR2Xge1JPx4.getParent();
	CQiKeqkiv = sq_GetCNRDObjectToActiveObject(CQiKeqkiv);
	local CQ1I6I1bOxq = CQR2Xge1JPx4.getSource();
	CQ1I6I1bOxq = sq_GetCNRDObjectToSQRCharacter(CQ1I6I1bOxq);
	if(CQ1I6I1bOxq && CQiKeqkiv && CQ1I6I1bOxq.getVar("HolyFlameobject").is_obj_vector(CQiKeqkiv))
		CQ1I6I1bOxq.getVar("HolyFlameobject").remove_obj_vector(CQiKeqkiv);						
	
	if(!CQiKeqkiv) return;
	if(!CQiKeqkiv.isMovablePos(CQiKeqkiv.getXPos(), CQiKeqkiv.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQiKeqkiv,200);
	return;
}


function onVaildTimeEnd_appendage_HolyFlameTarget(CQUtaCSf)
{
	if(!CQUtaCSf) return;

	local CQHbkfrSyZ = CQUtaCSf.getParent();
	local CQjhJUTtXl9W = CQUtaCSf.getSource();

	if(!CQjhJUTtXl9W || !CQHbkfrSyZ) {
		CQUtaCSf.setValid(false);
		return;
	}

}

function proc_appendage_HolyFlameTarget(CQE4kEJck)
{
	if(!CQE4kEJck)	return;
	local CQ4ZJZiCD3k = CQE4kEJck.getParent();
	local CQQPU9vO = CQE4kEJck.getSource();
	CQQPU9vO = sq_GetCNRDObjectToSQRCharacter(CQQPU9vO);
	if(!CQ4ZJZiCD3k || !CQQPU9vO)
	{
		CQE4kEJck.setValid(false);
		return;
	}
	local CQLy1v8eQp = CQE4kEJck.getVar("info").get_vector(0);
	local CQlnioL7M1VH = CQE4kEJck.getVar("info").get_vector(1);
	local CQrjR2pLc = CQE4kEJck.getVar("info").get_vector(2);
	local CQC5STga = CQE4kEJck.getVar("info").get_vector(3);
	local CQcXYrBTgN = CQE4kEJck.getAppendageInfo().getValidTime();	
	local CQAASAO3tYRk = CQE4kEJck.getTimer().Get();						
	local CQdSYMQH5 = (CQcXYrBTgN - CQAASAO3tYRk)/CQlnioL7M1VH;				
	if(CQdSYMQH5 < 1) CQdSYMQH5 = 1;
	CQE4kEJck.getVar("damage").setInt(0, CQLy1v8eQp*CQdSYMQH5);	
	
	
	if(CQE4kEJck.getVar("ani").get_obj_vector_size() == 0)
	{
		local CQyiVjhmnCz = "character/priest/effect/animation/atbrandofheresy/brandofheresy_eff01.ani";
		local CQNqrQMg = sq_AddDrawOnlyAniFromParent(CQ4ZJZiCD3k, CQyiVjhmnCz, 0, 1, CQC5STga);
		sq_moveWithParent(CQ4ZJZiCD3k, CQNqrQMg);
		CQE4kEJck.getVar("ani").push_obj_vector(CQNqrQMg);
	}
	
	
	if(IsInterval(CQE4kEJck, CQlnioL7M1VH))
	{
		local CQbl7OyGTI = CQQPU9vO.getMyPassiveObject(26464, 0);
		if(CQbl7OyGTI && CQ4ZJZiCD3k.isInDamagableState(CQbl7OyGTI))
		{
			local CQD8IVxio5M = sq_GetCurrentAttackInfo(CQbl7OyGTI);
			sq_SetCurrentAttackBonusRate(CQD8IVxio5M, CQLy1v8eQp);
			sq_SendHitObjectPacket(CQbl7OyGTI, CQ4ZJZiCD3k, 0, 0, CQC5STga);
		}
	}
	
	return;
}

function onStart_appendage_HolyFlameTarget(CQRBlR5v)
{
	if(!CQRBlR5v)	return;
	local CQiFLmHNwa = CQRBlR5v.getParent();
	appendage_onStart_HolyFlameTarget(CQRBlR5v);
	return;
}

function drawAppend_appendage_HolyFlameTarget(CQ1pTauSH3al, CQUQKXctY, CQHzqdX9IoF, CQj93baC, CQENopUOyb)
{
	if(!CQ1pTauSH3al) return;
	local CQ4GgLRzZuwu = CQ1pTauSH3al.getParent();
	if(!CQ4GgLRzZuwu)
	{
		CQ1pTauSH3al.setValid(false);
		return;
	}
	
	return;
}
