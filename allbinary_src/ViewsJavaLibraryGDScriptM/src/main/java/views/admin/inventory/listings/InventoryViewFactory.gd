# Generated Code Do Not Modify
# package views.admin.inventory.listings
class_name InventoryViewFactory
extends JObject

const jinterfaces_InventoryViewFactory = " "
const jclassname_InventoryViewFactory = "views.admin.inventory.listings.InventoryViewFactory"

func jfields_InventoryViewFactory():
    return self

func jinit_InventoryViewFactory_0():
    super.jinit_JObject_0()
    self.jfields_InventoryViewFactory()
    pass
    return self

static func getInstance_1(searchRequest):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67554 = InventorySearch.new().jinit_InventorySearch_1(searchRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67554
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "InventoryViewFactory", "getInstance(SearchRequest)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

