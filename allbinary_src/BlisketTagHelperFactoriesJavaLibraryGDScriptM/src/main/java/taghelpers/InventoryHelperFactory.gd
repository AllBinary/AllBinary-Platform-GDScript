# Generated Code Do Not Modify
# package taghelpers
class_name InventoryHelperFactory
extends JObject

const jinterfaces_InventoryHelperFactory = " "
const jclassname_InventoryHelperFactory = "taghelpers.InventoryHelperFactory"
var logUtil = null

func jfields_InventoryHelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InventoryHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_InventoryHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    while true:
        var jreturnN67520 = InventoryHelper.new().jinit_InventoryHelper_2(hashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67520
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

