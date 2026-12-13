# Generated Code Do Not Modify
# package admin.taghelpers
class_name BasicGroupItemsRequestHelper
extends ModifyTable

const jinterfaces_BasicGroupItemsRequestHelper = " "
const jclassname_BasicGroupItemsRequestHelper = "admin.taghelpers.BasicGroupItemsRequestHelper"
var logUtil = null
var basicItemData = null
var request = null
var id = null
var itemOne = null
var itemTwo = null
var itemThree = null
var itemFour = null
var itemFive = null
var itemSix = null
var itemSeven = null
var itemEight = null
var itemNine = null
var itemTen = null
var timeEntered = null
var lastModified = null

func jfields_BasicGroupItemsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_BasicGroupItemsRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_BasicGroupItemsRequestHelper()
    self.request = pageContext.getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_0():
    self.id = self.request.getParameter_1(self.basicItemData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemOne = self.request.getParameter_1(BasicGroupItemData.ITEM_ONE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemTwo = self.request.getParameter_1(BasicGroupItemData.ITEM_TWO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemThree = self.request.getParameter_1(BasicGroupItemData.ITEM_THREE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemFour = self.request.getParameter_1(BasicGroupItemData.ITEM_FOUR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemFive = self.request.getParameter_1(BasicGroupItemData.ITEM_FIVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemSix = self.request.getParameter_1(BasicGroupItemData.ITEM_SIX)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemSeven = self.request.getParameter_1(BasicGroupItemData.ITEM_SEVEN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemEight = self.request.getParameter_1(BasicGroupItemData.ITEM_EIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemNine = self.request.getParameter_1(BasicGroupItemData.ITEM_NINE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemTen = self.request.getParameter_1(BasicGroupItemData.ITEM_TEN)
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
    values.put_2(BasicGroupItemData.ITEM_ONE, self.itemOne)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_TWO, self.itemTwo)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_THREE, self.itemThree)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_FOUR, self.itemFour)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_FIVE, self.itemFive)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_SIX, self.itemSix)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_SEVEN, self.itemSeven)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_EIGHT, self.itemEight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_NINE, self.itemNine)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(BasicGroupItemData.ITEM_TEN, self.itemTen)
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
        values.add_1(self.itemOne)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemTwo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemThree)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemFour)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemFive)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemSix)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemSeven)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemEight)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemNine)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(self.itemTen)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        values.add_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().insert_1(values)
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
        BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().delete_1(self.id)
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
        BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().update_1(values)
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

