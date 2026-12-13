# Generated Code Do Not Modify
# package views.generic.inventory
class_name InventoryColumnUtil
extends JObject

const jinterfaces_InventoryColumnUtil = " "
const jclassname_InventoryColumnUtil = "views.generic.inventory.InventoryColumnUtil"
var logUtil = null
var basicItemData = null
static var instance = null
static func jget_instance():
    jclinit_InventoryColumnUtil()
    return instance
static func jset_instance(value):
    jclinit_InventoryColumnUtil()
    instance = value
    return value

static var jclinitstate_InventoryColumnUtil = false
static func jclinit_InventoryColumnUtil():
    if jclinitstate_InventoryColumnUtil:
        return
    jclinitstate_InventoryColumnUtil = true
    instance = InventoryColumnUtil.new().jinit_InventoryColumnUtil_0()

func jfields_InventoryColumnUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_InventoryColumnUtil_0():
    jclinit_InventoryColumnUtil()
    super.jinit_JObject_0()
    self.jfields_InventoryColumnUtil()
    return self

static func getInstance_0():
    jclinit_InventoryColumnUtil()
    return InventoryColumnUtil.instance

func getColumnWhereLike_3(inventoryEntity, category, column):
    self.logUtil.putF_3((J.jstrs("Start Category: ") + J.jstrs(category)), self, "getKeywords")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keywords = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vectorOfHashMaps = inventoryEntity.getAllRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vectorOfHashMaps.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var hashMap = vectorOfHashMaps.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var categoryName = hashMap.get_1(self.basicItemData.CATEGORY)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if ((not StringValidationUtil.getInstance_0().isEmpty_1(categoryName)) and J.s_startsWith_1(categoryName, category)):
                keywords.add_1(hashMap.get_1(column))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return keywords

