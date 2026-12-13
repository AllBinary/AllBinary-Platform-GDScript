# Generated Code Do Not Modify
# package views.generic.inventory
class_name InventoryView
extends HttpStoreComponentView

const jinterfaces_InventoryView = " DomNodeInterface "
const jclassname_InventoryView = "views.generic.inventory.InventoryView"
var logUtil = null

func jfields_InventoryView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InventoryView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_InventoryView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("Starting", self, "toXmlNode")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inventoryEntityInterface = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inventoryNode = document.createElement_1(InventoryData.INVENTORY)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var itemVector = inventoryEntityInterface.getItems_1(StoreFrontFactory.getInstance_1(getTransformInfoInterface_0().getStoreName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        inventoryNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, J.d_toString_0(itemVector.size_0())))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = itemVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var itemInterface = itemVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (itemInterface != null):
                    var node = BasicItemView.new().jinit_BasicItemView_2(itemInterface, BasicArrayListD.new().jinit_BasicArrayListD_0()).toXmlNode_1(document)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    inventoryNode.appendChild_1(node)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    self.logUtil.putF_3("Inventory", self, "toXmlNode")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return inventoryNode
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68882 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68882
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view Inventory"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

