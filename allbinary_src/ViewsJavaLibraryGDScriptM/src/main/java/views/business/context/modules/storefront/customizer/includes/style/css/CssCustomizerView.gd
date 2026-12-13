# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css
class_name CssCustomizerView
extends HttpStoreComponentView

const jinterfaces_CssCustomizerView = " "
const jclassname_CssCustomizerView = "views.business.context.modules.storefront.customizer.includes.style.css.CssCustomizerView"
var logUtil = null
var styleValidationInterface = null

func jfields_CssCustomizerView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CssCustomizerView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_CssCustomizerView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self.styleValidationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67509 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67509
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

