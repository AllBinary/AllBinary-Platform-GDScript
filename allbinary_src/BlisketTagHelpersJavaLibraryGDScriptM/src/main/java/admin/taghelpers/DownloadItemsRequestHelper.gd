# Generated Code Do Not Modify
# package admin.taghelpers
class_name DownloadItemsRequestHelper
extends ModifyTable

const jinterfaces_DownloadItemsRequestHelper = " "
const jclassname_DownloadItemsRequestHelper = "admin.taghelpers.DownloadItemsRequestHelper"
var logUtil = null
var downloadableItem = null

func jfields_DownloadItemsRequestHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DownloadItemsRequestHelper_2(hashMap, pageContext):
    super.jinit_ModifyTable_0()
    self.jfields_DownloadItemsRequestHelper()
    var inventoryTag = hashMap.get_1(AbTagData.PARENT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inventoryItemViewParentTagHelper = InventoryItemViewParentTagHelper.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var downloadableInventoryItemView = inventoryItemViewParentTagHelper.getDownloadableInventoryItemView_1(inventoryTag)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.downloadableItem = downloadableInventoryItemView.getDownloadableItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_0():
    while true:
        var vector = self.downloadableItem.toVector_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().insert_1(vector)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = (J.jstrs((J.jstrs("Successfully inserted ") + J.jstr(self.downloadableItem.getId_0()))) + J.jstrs(" into downloaditems table"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = (J.jstrs((J.jstrs("Failed to insert ") + J.jstr(self.downloadableItem.getId_0()))) + J.jstrs(" into downloaditems table"))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "inserts()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().delete_1(self.downloadableItem.getId_0())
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
        var values = self.downloadableItem.toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().update_1(values)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3((J.jstrs((J.jstr(self.downloadableItem.getId_0()) + J.jstrs(CommonSeps.getInstance_0().SPACE))) + J.jstrs(success)), self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = (J.jstrs("Failed to update: ") + J.jstr(self.downloadableItem.getId_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

