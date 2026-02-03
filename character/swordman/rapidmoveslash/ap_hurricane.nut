function sq_AddFunctionName(appendage) {
	appendage.sq_AddFunctionName("proc", "proc_appendage_swordman_hurricane");
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_swordman_hurricane")
}
function onStart_appendage_swordman_hurricane(appendage) {
	if (!appendage) return;
	local damager = appendage.getParent();
	local obj = damager.getVar().get_obj_vector(damager.getVar().get_obj_vector_size()-1);
	local timeGap = damager.getVar("timeGap").get_vector(0); //��̰
	appendage.getVar().clear_timer_vector();
	appendage.getVar().push_timer_vector();
	local t = appendage.getVar().get_timer_vector(0);
	t.setParameter(timeGap, -1); //���1����?��̰ ���2������� -1?�����
	t.resetInstant(0); //������ ������������������
	local startTime = appendage.getTimer().Get();
	appendage.getVar("StartTime").clear_vector();
	appendage.getVar("StartTime").push_vector(startTime);
}
//����������?ap
function proc_appendage_swordman_hurricane(appendage) {
	if (!appendage) return;
	//���Өtimer����� ��������������� �����������������ܨ��

	local damager = appendage.getParent();
	//��������obj
	local obj = damager.getVar().get_obj_vector(damager.getVar().get_obj_vector_size()-1);
	local hitNumTotal = damager.getVar("hitNumTotal").get_vector(0); //��ܨ����������������?����߾
	local timeGap = damager.getVar("timeGap").get_vector(0); //��̰

	local startTime = appendage.getVar("StartTime").get_vector(0);
	local currentTime = appendage.getTimer().Get();
	if (currentTime - startTime > timeGap) {
		appendage.getVar("StartTime").set_vector(0, currentTime);
	}
	//print("============hitNumTotal= " + hitNumTotal);
	//	print("------------t.isEnd()="+t.isEnd());
	//��ڪ����� �������⦣���?����?ap
	if (!damager) {
		appendage.setValid(false); //��?
		return;
	}
	local t = appendage.getVar().get_timer_vector(0);
	local curNumTotal = damager.getVar("curNumTotal").get_vector(0);
	if (t) {
		//		local useTime = appendage.getTimer().Get() + t.getEventTerm(); //�����������ۡ
		//print("============curNumTotal= " + curNumTotal);
		if (curNumTotal < hitNumTotal) {
			local useTime = startTime + t.getEventTerm(); //�����������ۡ
			//print("============useTime= " + useTime);
			if (t.isOnEvent(useTime) == true) {
				sq_SendHitObjectPacketWithNoStuck(obj, damager, 0, 0, 0); //ۡ��������٤����̪
				damager.getVar("curNumTotal").set_vector(0, curNumTotal += 1);
			}

		}

	}

}