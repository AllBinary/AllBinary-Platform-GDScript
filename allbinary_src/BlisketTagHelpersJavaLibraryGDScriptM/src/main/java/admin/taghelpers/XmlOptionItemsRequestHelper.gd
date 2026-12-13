# Generated Code Do Not Modify
# package admin.taghelpers
class_name XmlOptionItemsRequestHelper
extends ModifyTable

const jinterfaces_XmlOptionItemsRequestHelper = " "
const jclassname_XmlOptionItemsRequestHelper = "admin.taghelpers.XmlOptionItemsRequestHelper"
var logUtil = null
var basicItemData = null
var request = null
var id = null
var xmlFileStatus = null
var optionXmlFile = null
var timeEntered = null
var lastModified = null

func jfields_XmlOptionItemsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_XmlOptionItemsRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_XmlOptionItemsRequestHelper()
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.xmlFileStatus = self.request.getParameter_1(XmlOptionItemData.XML_FILE_STATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionXmlFile = self.request.getParameter_1(XmlOptionItemData.OPTION_XML_FILE)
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
    values.put_2(XmlOptionItemData.XML_FILE_STATUS, self.xmlFileStatus)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(XmlOptionItemData.OPTION_XML_FILE, self.optionXmlFile)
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
        values.add_1(self.xmlFileStatus)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.optionXmlFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        XmlOptionItemsEntityFactory.getInstance_0().getXmlOptionItemsEntityInstance_0().insert_1(values)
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
        XmlOptionItemsEntityFactory.getInstance_0().getXmlOptionItemsEntityInstance_0().delete_1(self.id)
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
        var success = "Update Successful"
        var values = getHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        XmlOptionItemsEntityFactory.getInstance_0().getXmlOptionItemsEntityInstance_0().update_1(values)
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

