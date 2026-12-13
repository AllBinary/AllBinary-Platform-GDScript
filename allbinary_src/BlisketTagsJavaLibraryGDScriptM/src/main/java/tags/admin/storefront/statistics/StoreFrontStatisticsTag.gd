# Generated Code Do Not Modify
# package tags.admin.storefront.statistics
class_name StoreFrontStatisticsTag
extends StoreValidationTransformTag

const jinterfaces_StoreFrontStatisticsTag = " "
const jclassname_StoreFrontStatisticsTag = "tags.admin.storefront.statistics.StoreFrontStatisticsTag"

func jfields_StoreFrontStatisticsTag():
    return self

func jinit_StoreFrontStatisticsTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_StoreFrontStatisticsTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Validation StoreFrontStatistics View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.storefront.statistics.ValidationStoreFrontStatisticsView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN65952 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN65952
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontStatisticsTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontStatisticsTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

