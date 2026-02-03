function sq_AddFunctionName(appendage)
{
        appendage.sq_AddFunctionName("onStart", "onStart_appendage_fighter_judo")
}

function onStart_appendage_fighter_judo(appendage)
{
        if(!appendage) {
            return;
        }
        local parentObj = appendage.getParent();
        local sourceObj = appendage.getSource();


        if(!sourceObj || !parentObj) {
            appendage.setValid(false);
            return;
        }    
}