# Generated Code Do Not Modify
# package taghelpers
class_name StoreTagWorkFlowHelper
extends TagHelper

const jinterfaces_StoreTagWorkFlowHelper = " "
const jclassname_StoreTagWorkFlowHelper = "taghelpers.StoreTagWorkFlowHelper"
var logUtil = null
var abeClientInformation = null
var storeWorkFlowInterface = null

func jfields_StoreTagWorkFlowHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_StoreTagWorkFlowHelper_2(hashMap, pageContext):
    super.jinit_TagHelper_0()
    self.jfields_StoreTagWorkFlowHelper()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
        self.logUtil.putF_3((J.jstrs("Properties: ") + J.jstrs(J.d_toString_0(hashMap))), self, "StoreTagWorkFlowHelper()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeWorkFlowInterface = StoreTagWorkFlowFactory.getInstance_0().getInstance_3(self.abeClientInformation, hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
            self.logUtil.putF_3("Process", self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68092 = self.storeWorkFlowInterface.process_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68092
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to process workflow: "
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

