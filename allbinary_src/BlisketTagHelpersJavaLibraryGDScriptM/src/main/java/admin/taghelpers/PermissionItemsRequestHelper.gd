# Generated Code Do Not Modify
# package admin.taghelpers
class_name PermissionItemsRequestHelper
extends ModifyTable

const jinterfaces_PermissionItemsRequestHelper = " "
const jclassname_PermissionItemsRequestHelper = "admin.taghelpers.PermissionItemsRequestHelper"
var logUtil = null
var basicItemData = null
var request = null
var id = null
var enabled = null
var number = null
var who = null
var what = null
var type = null
var remoteAddr = null
var startTime = null
var endTime = null
var price = null
var timeEntered = null
var lastModified = null

func jfields_PermissionItemsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_PermissionItemsRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_PermissionItemsRequestHelper()
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.number = self.request.getParameter_1(self.basicItemData.NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.enabled = self.request.getParameter_1(EntryData.getInstance_0().ENABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.who = self.request.getParameter_1(PermissionItemData.WHO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.what = self.request.getParameter_1(PermissionItemData.WHAT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.type = self.request.getParameter_1(PermissionItemData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.remoteAddr = self.request.getParameter_1(PermissionItemData.REMOTE_ADDR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.startTime = self.request.getParameter_1(PermissionItemData.START_TIME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.endTime = self.request.getParameter_1(PermissionItemData.END_TIME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.price = self.request.getParameter_1(self.basicItemData.PRICE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeEntered = self.request.getParameter_1(EntryData.getInstance_0().TIMECREATED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lastModified = self.request.getParameter_1(EntryData.getInstance_0().LASTMODIFIED)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getHashMap_0():
    var values = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(self.basicItemData.ID, self.id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(self.basicItemData.NUMBER, self.number)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().ENABLE, self.enabled)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(PermissionItemData.WHO, self.who)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(PermissionItemData.WHAT, self.what)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(PermissionItemData.TYPE, self.type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(PermissionItemData.REMOTE_ADDR, self.remoteAddr)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(PermissionItemData.START_TIME, self.startTime)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(PermissionItemData.END_TIME, self.endTime)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(self.basicItemData.PRICE, self.price)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func insert_0():
    while true:
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.number)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.enabled)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.who)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.what)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.type)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.remoteAddr)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.startTime)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.endTime)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.price)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = (J.jstrs((J.jstrs("Successfully inserted ") + J.jstrs(self.id))) + J.jstrs(" into items table"))
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = (J.jstrs((J.jstrs("Failed to insert ") + J.jstrs(self.id))) + J.jstrs(" into items table"))
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "inserts()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().delete_1(self.id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "Successfully deleted"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to delete"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var success = "Update Pricing Successful"
        var values = getHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().update_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.id).append_1(CommonSeps.getInstance_0().SPACE).append_1(success)), self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = (J.jstrs("Failed to update: ") + J.jstrs(self.id))
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

