# Generated Code Do Not Modify
# package views.admin.storefront.statistics
class_name ValidationStoreFrontStatisticsView
extends StoreFrontStatisticsComponent

const jinterfaces_ValidationStoreFrontStatisticsView = " ValidationComponentInterface "
const jclassname_ValidationStoreFrontStatisticsView = "views.admin.storefront.statistics.ValidationStoreFrontStatisticsView"
var logUtil = null
var newStoreFrontInterface = null

func jfields_ValidationStoreFrontStatisticsView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ValidationStoreFrontStatisticsView_1(transformInfoInterface):
    super.jinit_StoreFrontStatisticsComponent_1(transformInfoInterface)
    self.jfields_ValidationStoreFrontStatisticsView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var valid = true
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Never")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67783 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67783
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

