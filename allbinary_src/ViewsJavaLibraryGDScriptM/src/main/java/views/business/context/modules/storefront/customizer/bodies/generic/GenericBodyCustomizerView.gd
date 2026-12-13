# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic
class_name GenericBodyCustomizerView
extends HttpStoreComponentView

const jinterfaces_GenericBodyCustomizerView = " DomNodeInterface "
const jclassname_GenericBodyCustomizerView = "views.business.context.modules.storefront.customizer.bodies.generic.GenericBodyCustomizerView"
var logUtil = null
var body = null
static var NAME = "None"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_GenericBodyCustomizerView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericBodyCustomizerView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_GenericBodyCustomizerView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self.body)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    var pageName = TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(getTransformInfoInterface_0().getName_0(), getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if StringValidationUtil.getInstance_0().isEmpty_1(pageName):
        pageName = GenericBodyCustomizerView.NAME
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNameValueNodes_3(document, PageData.getInstance_0().NAME, pageName)

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = XmlDocumentHelper.toString_1(getDoc_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = StoreTransformer.new().jinit_StoreTransformer_2(self.abeClientInformation, getTransformInfoInterface_0()).translate_1(success)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68521 = StringEscapeUtils.unescapeHtml3_1(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68521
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

