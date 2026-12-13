# Generated Code Do Not Modify
# package admin.taghelpers
class_name WorkFlowRequestHelper
extends ModifyTable

const jinterfaces_WorkFlowRequestHelper = " "
const jclassname_WorkFlowRequestHelper = "admin.taghelpers.WorkFlowRequestHelper"
var logUtil = null
var abeClientInformation = null
var workFlowInterface = null

func jfields_WorkFlowRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_WorkFlowRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_WorkFlowRequestHelper()
    self.workFlowInterface = NewWorkFlowFactory.getInstance_0().getInstance_3(self.abeClientInformation, hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func delete_0():
    while true:
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        WorkFlowEntityFactory.getInstance_0().create2_0().delete_2(self.workFlowInterface.getName_0(), stringUtil.EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = (J.jstrs((J.jstrs((J.jstrs((J.jstrs("Successfully Removed the workflow with ") + J.jstr(WorkFlowData.getInstance_0().NAME))) + J.jstrs("= "))) + J.jstrs(self.workFlowInterface.getName_0()))) + J.jstrs(" from "))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        while true:
            var error = (J.jstrs((J.jstrs((J.jstrs((J.jstrs("Failed to remove workflow with ") + J.jstr(WorkFlowData.getInstance_0().NAME))) + J.jstrs("= "))) + J.jstrs(self.workFlowInterface.getName_0()))) + J.jstrs(" from "))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            JThrowable.jraise(Exception.new().jinit_Exception_1(e))
            break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e2 = JThrowable.take()
            var error = "Failed to get data from workflowinterface to set error string"
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
                self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e2)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return error
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func insert_0():
    while true:
        var success = "New User Successfully added to the Users Table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "add()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add User"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "add()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var success = "Updated WorkFlow Successfully"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update WorkFlow"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

