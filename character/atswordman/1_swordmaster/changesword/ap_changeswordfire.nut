
function sq_AddFunctionName(CQklw6EbFTyREf)
{
	CQklw6EbFTyREf.sq_AddFunctionName("proc", "proc_appendage_ChangeSwordFire")
	CQklw6EbFTyREf.sq_AddFunctionName("onStart", "onStart_appendage_ChangeSwordFire")
	CQklw6EbFTyREf.sq_AddFunctionName("onEnd", "onEnd_appendage_ChangeSwordFire")
	CQklw6EbFTyREf.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ChangeSwordFire")
}

function onVaildTimeEnd_appendage_ChangeSwordFire(CQa84cnf9E8)
{
	if(!CQa84cnf9E8) return;

	local CQ5BQSdDa2sXa = CQa84cnf9E8.getParent();
	local CQwF4MCtMn = CQa84cnf9E8.getSource();

	if(!CQwF4MCtMn || !CQ5BQSdDa2sXa) {
		CQa84cnf9E8.setValid(false);
		return;
	}

}

function onStart_appendage_ChangeSwordFire(CQZpEjscroFo)
{
	if(!CQZpEjscroFo)	return;
	local CQzQjQmVKMvwid = CQZpEjscroFo.getParent();
	
	return;
}

function onEnd_appendage_ChangeSwordFire(CQOxGO1OgvC)
{
	if(!CQOxGO1OgvC)	return;
	destroyObjectByVar(CQOxGO1OgvC, "pool");
	
	local CQ8dnBSePAwvm = CQOxGO1OgvC.getParent();
	CQ8dnBSePAwvm = sq_GetCNRDObjectToActiveObject(CQ8dnBSePAwvm);
	if(!CQ8dnBSePAwvm) return;
	
	return;
}

function proc_appendage_ChangeSwordFire(CQrMMRr75B3jtZ)
{
	if(!CQrMMRr75B3jtZ)	return;
	local CQCHumTZUco = CQrMMRr75B3jtZ.getParent();
	local CQcaMs2aVOfVb = CQrMMRr75B3jtZ.getSource();
	CQcaMs2aVOfVb = sq_GetCNRDObjectToCollisionObject(CQcaMs2aVOfVb);
	if(!CQcaMs2aVOfVb || !CQCHumTZUco) {
		CQrMMRr75B3jtZ.setValid(false);
		return;
	}
	local CQAeyXDTlX = CQrMMRr75B3jtZ.getVar("info").get_vector(0);
	local CQdcddY4Gzla = CQrMMRr75B3jtZ.getVar("info").get_vector(1);
	local CQbYAn8HdsK = CQrMMRr75B3jtZ.getVar("info").get_vector(2);
	local CQFRcpLme4Uvj = CQrMMRr75B3jtZ.getTimer().Get();
	
	local CQg2CLph1k = 0;
	local CQoKe7bMYEW6 = CQCHumTZUco.getCurrentAnimation() ? sq_GetObjectHeight(CQCHumTZUco)/2:20;
	
	for(local CQ2I6Y9iI26Vf9 = 0; CQ2I6Y9iI26Vf9 < CQAeyXDTlX; CQ2I6Y9iI26Vf9++)
	{
		local CQmWeiObhna = CQrMMRr75B3jtZ.getVar("poolT").get_ct_vector(CQ2I6Y9iI26Vf9);
		if(!CQmWeiObhna) continue;
		local CQJv6HQNyihaR = CQrMMRr75B3jtZ.getVar("pool").get_obj_vector(CQ2I6Y9iI26Vf9);
		if(CQJv6HQNyihaR)
		{
			local CQkga5hSXM = CQJv6HQNyihaR.getCurrentAnimation().getCurrentTime();
			if(CQkga5hSXM >= CQdcddY4Gzla)
			{
				CQJv6HQNyihaR.setValid(false);
				
			}
			if(CQmWeiObhna.Get() > CQbYAn8HdsK && CQCHumTZUco.isInDamagableState(CQcaMs2aVOfVb))
			{
				local CQa4kxNtmvcb = CQrMMRr75B3jtZ.getVar("pool").get_obj_vector(CQ2I6Y9iI26Vf9);
				if(CQa4kxNtmvcb)
				{
					CQg2CLph1k = CQa4kxNtmvcb.getXPos() - CQCHumTZUco.getXPos();
					CQoKe7bMYEW6 = CQa4kxNtmvcb.getZPos() - CQCHumTZUco.getZPos();
				}
				sq_SendHitObjectPacket(CQcaMs2aVOfVb, CQCHumTZUco, CQg2CLph1k, 0, CQoKe7bMYEW6);
				CQmWeiObhna.Reset();
				CQmWeiObhna.Start(10000,0);
			}
		}
	}
	
	return;
}
