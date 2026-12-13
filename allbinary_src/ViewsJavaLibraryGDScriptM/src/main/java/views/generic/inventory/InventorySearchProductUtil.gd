# Generated Code Do Not Modify
# package views.generic.inventory
class_name InventorySearchProductUtil
extends JObject

const jinterfaces_InventorySearchProductUtil = " "
const jclassname_InventorySearchProductUtil = "views.generic.inventory.InventorySearchProductUtil"
var logUtil = null
var commonStrings = null
var ITEM_NOT_FOUND = "Item Not Found."
static var instance = null
static func jget_instance():
    jclinit_InventorySearchProductUtil()
    return instance
static func jset_instance(value):
    jclinit_InventorySearchProductUtil()
    instance = value
    return value

static var jclinitstate_InventorySearchProductUtil = false
static func jclinit_InventorySearchProductUtil():
    if jclinitstate_InventorySearchProductUtil:
        return
    jclinitstate_InventorySearchProductUtil = true
    instance = InventorySearchProductUtil.new().jinit_InventorySearchProductUtil_0()

func jfields_InventorySearchProductUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InventorySearchProductUtil_0():
    jclinit_InventorySearchProductUtil()
    super.jinit_JObject_0()
    self.jfields_InventorySearchProductUtil()
    return self

static func getInstance_0():
    jclinit_InventorySearchProductUtil()
    return InventorySearchProductUtil.instance

func getProduct_3(abeClientInformation, searchRequest, product):
    while true:
        var inventoryEntityInterface = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var itemInterface = inventoryEntityInterface.getItem_1(product)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (itemInterface != null):
            var viewDocumentInterface = TransformStoreDocumentFactory.getInstance_1(searchRequest)
            if JThrowable.any_pending and JThrowable.pending != null: break
            viewDocumentInterface.getBaseNode_0().appendChild_1(BasicItemView.new().jinit_BasicItemView_2(itemInterface, BasicArrayListD.new().jinit_BasicArrayListD_0()).toXmlNode_1(viewDocumentInterface.getDoc_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var success = XmlDocumentHelper.toString_1(viewDocumentInterface.getDoc_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var outputStr = StoreTransformer.new().jinit_StoreTransformer_2(abeClientInformation, TransformInfoHttpSearch.new().jinit_TransformInfoHttpSearch_1(searchRequest)).translate_1(success)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return outputStr
        else:
            return self.ITEM_NOT_FOUND
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "getProduct", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(Exception.new().jinit_Exception_1("Failed to getProduct"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

