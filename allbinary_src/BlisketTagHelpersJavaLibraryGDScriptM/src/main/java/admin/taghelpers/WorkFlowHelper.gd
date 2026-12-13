# Generated Code Do Not Modify
# package admin.taghelpers
class_name WorkFlowHelper
extends BasicTable

const jinterfaces_WorkFlowHelper = " "
const jclassname_WorkFlowHelper = "admin.taghelpers.WorkFlowHelper"
var logUtil = null
var hashMap = null
var pageContext = null
var portion = null

func jfields_WorkFlowHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_WorkFlowHelper_2(hashMap, pageContext):
    super.jinit_BasicTable_0()
    self.jfields_WorkFlowHelper()
    self.hashMap = hashMap
    self.pageContext = pageContext
    self.portion = Portion.new().jinit_Portion_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func drop_0():
    while true:
        var jreturnN67545 = WorkFlowEntityFactory.getInstance_0().create2_0().dropTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67545
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to drop view info table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_0():
    while true:
        var jreturnN67833 = WorkFlowEntityFactory.getInstance_0().create2_0().createTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67833
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to create workflow table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restore_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().restoreTable_2(WorkFlowEntityFactory.getInstance_0().create2_0(), self.portion)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "restore()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to restore backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "restore()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func backup_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().backupTable_1(WorkFlowEntityFactory.getInstance_0().create2_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "backup()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to make backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

