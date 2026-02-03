
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_ChangQing751675335_ItemSlot")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_ChangQing751675335_ItemSlot")
	appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_ChangQing751675335_ItemSlot")
}

function proc_appendage_ChangQing751675335_ItemSlot(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	local obj = sq_GetCNRDObjectToSQRCharacter(obj);
	if(!obj) return;

	local time = appendage.getTimer().Get();
	local t = appendage.getVar().get_timer_vector(0);
	if(t.isOnEvent(time))
	{
		local slotIndex = cqx_getItemSlotIndex(obj, 5);
		
		local change_appendage = appendage.sq_getChangeStatus("ChangQing751675335_ItemSlot6");
		if(!change_appendage)
			change_appendage = appendage.sq_AddChangeStatus("ChangQing751675335_ItemSlot6", obj, obj, 0, 0, true, 0);
		if(change_appendage)
		{
			change_appendage.clearParameter();
			local slotIndex = cqx_getItemSlotIndex(obj, 5);
			if(CHANGQING_ITEMSLOT_EQUIPMENTINFO.rawin(slotIndex))
			{	
				local arrInfo = CHANGQING_ITEMSLOT_EQUIPMENTINFO[slotIndex];
				change_appendage.addParameter(0, true, arrInfo[0].tofloat()); //ÕôÕá%
				change_appendage.addParameter(1, true, arrInfo[1].tofloat()); //òªÕô%
				change_appendage.addParameter(3, true, arrInfo[2].tofloat()); //ô÷Õô%
				change_appendage.addParameter(2, true, arrInfo[3].tofloat()); //ïñãê%

				change_appendage.addParameter(0, false, arrInfo[4].tofloat()); //ÕôÕá
				change_appendage.addParameter(1, false, arrInfo[5].tofloat()); //òªÕô
				change_appendage.addParameter(3, false, arrInfo[6].tofloat()); //ô÷Õô
				change_appendage.addParameter(2, false, arrInfo[7].tofloat()); //ïñãê

				change_appendage.addParameter(6, true, arrInfo[8].tofloat()); //Úª×âÍôÌªÕô%
				change_appendage.addParameter(7, true, arrInfo[9].tofloat()); //ØªÛöÍôÌªÕô%
				change_appendage.addParameter(53, true, arrInfo[10].tofloat()); //Ô¼Ø¡ÍôÌªÕô%
				change_appendage.addParameter(54, true, arrInfo[11].tofloat()); //Ô¼Ø¡ÍôÌªÕô%

				change_appendage.addParameter(4, false, arrInfo[12].tofloat()); //Úª×âÍôÌªÕô
				change_appendage.addParameter(31, false, arrInfo[13].tofloat()); //ØªÛöÍôÌªÕô
				change_appendage.addParameter(53, false, arrInfo[14].tofloat()); //Ô¼Ø¡ÍôÌªÕô
				change_appendage.addParameter(54, false, arrInfo[15].tofloat()); //Ô¼Ø¡ÍôÌªÕô

				change_appendage.addParameter(10, false, arrInfo[16].tofloat()*10.0); //ÍôÌªáÜÓø
				change_appendage.addParameter(11, false, arrInfo[17].tofloat()*10.0); //ì¹ÔÑáÜÓø
				change_appendage.addParameter(12, false, arrInfo[18].tofloat()*10.0); //à·Û¯áÜÓø

				change_appendage.addParameter(15, false, arrInfo[19].tofloat()); //Úª×âøìÌªáã
				change_appendage.addParameter(16, false, arrInfo[20].tofloat()); //ØªÛöøìÌªáã

				change_appendage.addParameter(42, false, arrInfo[21].tofloat()); //ûıq
				change_appendage.addParameter(43, false, arrInfo[22].tofloat()); //â©q
				change_appendage.addParameter(44, false, arrInfo[23].tofloat()); //äŞq
				change_appendage.addParameter(45, false, arrInfo[24].tofloat()); //ÎÃq
				change_appendage.addParameter(46, false, arrInfo[25].tofloat()); //á¶êóáÕq

				change_appendage.addParameter(49, true, -arrInfo[26].tofloat()); //CD

				change_appendage.addParameter(50, false, arrInfo[27].tofloat()); //Úª×âøìÌªß¿úª
				change_appendage.addParameter(51, false, arrInfo[28].tofloat()); //ØªÛöøìÌªß¿úª						
			}
		}
	}
}

function onStart_appendage_ChangQing751675335_ItemSlot(appendage)
{
	if(!appendage) 	return;

	appendage.getVar().clear_timer_vector();
	appendage.getVar().push_timer_vector();
	local t = appendage.getVar().get_timer_vector(0);
	t.setParameter(150, -1);
	t.resetInstant(0);
	t.setEventOnStart(true);//

	return;
}
function onAttackParent_appendage_ChangQing751675335_ItemSlot(appendage, realAttacker, damager, boundingBox, isStuck) {
    if (!appendage) return;
    if (!damager.isObjectType(17)) return;
    local obj = appendage.getParent();
    obj = sq_GetCNRDObjectToActiveObject(obj);
    damager = sq_GetCNRDObjectToActiveObject(damager);
    if (!obj || !damager) return;
    if (obj.getTeam() == damager.getTeam()) return;
    if (damager.isDead()) {
        sq_IntVectorClear(sq_GetGlobalIntVector());
        sq_IntVectorPush(sq_GetGlobalIntVector(), 0);
        sq_AddSetStatePacketActiveObject(damager, STATE_DIE, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
    }
}