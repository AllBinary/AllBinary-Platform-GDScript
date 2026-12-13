# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicOptionItemsRequestHelper
extends ModifyTable

const jinterfaces_BasicOptionItemsRequestHelper = " "
const jclassname_BasicOptionItemsRequestHelper = "admin.taghelpers.BasicOptionItemsRequestHelper"
var logUtil = null
var basicItemData = null
var request = null
var id = null
var optionOneTitle = null
var defaultOptionItem = null
var defaultOptionValue = null
var optionItem = null
var optionValue = null
var timeEntered = null
var lastModified = null

func jfields_BasicOptionItemsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_BasicOptionItemsRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_BasicOptionItemsRequestHelper()
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.optionItem = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.id = self.request.getParameter_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionOneTitle = self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_TITLE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.defaultOptionItem = self.request.getParameter_1(BasicOptionItemData.DEFAULT_OPTION_ITEM)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.defaultOptionValue = self.request.getParameter_1(BasicOptionItemData.DEFAULT_OPTION_VALUE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_ONE_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_ONE_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_TWO_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_TWO_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_THREE_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_THREE_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_FOUR_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_FOUR_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_FIVE_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_FIVE_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_SIX_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_SIX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionItem.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_NINE_ITEM))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionValue.add_1(self.request.getParameter_1(BasicOptionItemData.OPTION_ONE_NINE_VALUE))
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
    values.put_2(BasicOptionItemData.OPTION_ONE_ONE_ITEM, self.optionItem.get_1(0))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_ONE_VALUE, self.optionValue.get_1(0))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_TWO_ITEM, self.optionItem.get_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_TWO_VALUE, self.optionValue.get_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_THREE_ITEM, self.optionItem.get_1(2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_THREE_VALUE, self.optionValue.get_1(2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_FOUR_ITEM, self.optionItem.get_1(3))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_FOUR_VALUE, self.optionValue.get_1(3))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_FIVE_ITEM, self.optionItem.get_1(4))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_FIVE_VALUE, self.optionValue.get_1(4))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_SIX_ITEM, self.optionItem.get_1(5))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_SIX_VALUE, self.optionValue.get_1(5))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM, self.optionItem.get_1(6))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE, self.optionValue.get_1(6))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM, self.optionItem.get_1(7))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE, self.optionValue.get_1(7))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_NINE_ITEM, self.optionItem.get_1(8))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicOptionItemData.OPTION_ONE_NINE_VALUE, self.optionValue.get_1(8))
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
        var size = self.optionValue.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                values.add_1(self.optionValue.get_1(index))
                if JThrowable.any_pending and JThrowable.pending != null: break
                values.add_1(self.optionItem.get_1(index))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().insert_1(values)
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
        BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().delete_1(self.id)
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
        BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().update_1(values)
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

