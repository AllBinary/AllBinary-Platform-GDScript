# Generated Code Do Not Modify
# package views.admin.inventory.listings
class_name ProductListingFactory
extends JObject

const jinterfaces_ProductListingFactory = " "
const jclassname_ProductListingFactory = "views.admin.inventory.listings.ProductListingFactory"

func jfields_ProductListingFactory():
    return self

func jinit_ProductListingFactory_0():
    super.jinit_JObject_0()
    self.jfields_ProductListingFactory()
    pass
    return self

static func getInstance_1(searchRequest):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67489 = ProductListing.new().jinit_ProductListing_1(searchRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67489
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, "ProductListingFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

