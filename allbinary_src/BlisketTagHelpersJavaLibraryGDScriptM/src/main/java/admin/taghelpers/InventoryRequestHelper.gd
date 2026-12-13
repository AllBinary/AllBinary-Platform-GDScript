# Generated Code Do Not Modify
# package admin.taghelpers
class_name InventoryRequestHelper
extends ModifyTable

const jinterfaces_InventoryRequestHelper = " "
const jclassname_InventoryRequestHelper = "admin.taghelpers.InventoryRequestHelper"
var logUtil = null
var basicItemData = null
var itemInterface = null

func jfields_InventoryRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_InventoryRequestHelper_2(propertiesHashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_InventoryRequestHelper()
    var inventoryTag = propertiesHashMap.get_1(AbTagData.PARENT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var itemView = InventoryItemViewParentTagHelper.getInstance_0().getInventoryItemView_1(inventoryTag)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.itemInterface = itemView.getItemInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_0():
    while true:
        var dataMappingInterface = getItemInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var values = dataMappingInterface.toVector_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().insert_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "Successfully Added Product"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add item to Inventory"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insert()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        var dataMappingInterface = getItemInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var id = dataMappingInterface.getKey_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().deleteWhere_2(self.basicItemData.ID, id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Successfully Removed the item with ")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.basicItemData.ID)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("=")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" from to the Inventory table")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to remove item with from Inventory"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.tagStrings.DO_START_TAG, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        delete_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        insert_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "Item Successfully Updated"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed To Update Item"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getItemInterface_0():
    return self.itemInterface

