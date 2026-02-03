function setCustomData_po_Turnhill_Finish(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY){
setData(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY);
};

function onEndCurrentAni_po_Turnhill_Finish(EDE4CvsO7QuyHl){
endAni(EDE4CvsO7QuyHl);
};


function setCustomData_po_WildCannonSpikeFinish(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY){
setData(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY);
};

function onEndCurrentAni_po_WildCannonSpikeFinish(EDE4CvsO7QuyHl){
endAni(EDE4CvsO7QuyHl);
};

function setCustomData_po_hurricanesupersuplex(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY){
setData(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY);
};

function onEndCurrentAni_po_hurricanesupersuplex(EDE4CvsO7QuyHl){
endAni(EDE4CvsO7QuyHl);
};

function setData(g44WEOc5oTb2t9i1lq, H2YWtLmi885OY){
	local D3jdBeVLJ5IBpA2lvsu2DF = sq_GetCurrentAttackInfo(g44WEOc5oTb2t9i1lq);
	sq_SetCurrentAttackPower(D3jdBeVLJ5IBpA2lvsu2DF,H2YWtLmi885OY.readDword());
}

function endAni(EDE4CvsO7QuyHl){
if(!EDE4CvsO7QuyHl.isMyControlObject())return;
sq_SendDestroyPacketPassiveObject(EDE4CvsO7QuyHl);
}