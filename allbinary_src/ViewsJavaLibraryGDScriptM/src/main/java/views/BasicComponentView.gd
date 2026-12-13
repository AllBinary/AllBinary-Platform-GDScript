# Generated Code Do Not Modify
# package views
class_name BasicComponentView
extends JObject

const jinterfaces_BasicComponentView = " TransformInterface "
const jclassname_BasicComponentView = "views.BasicComponentView"
var logUtil = null
var commonStrings = null
var abeClientInformation = null
var transformDocumentInterface = null
var transformInfoInterface = null
var NO_TYPE = 0

func jfields_BasicComponentView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_BasicComponentView_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_BasicComponentView()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTransformInfoInterface_1(transformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTransformDocumentInterface_1(TransformDocumentFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return self.NO_TYPE

func getTransformDocumentInterface_0():
    return self.transformDocumentInterface

func setTransformDocumentInterface_1(transformDocumentInterface):
    self.transformDocumentInterface = transformDocumentInterface

func getTransformInfoInterface_0():
    return self.transformInfoInterface

func setTransformInfoInterface_1(transformInfoInterface):
    self.transformInfoInterface = transformInfoInterface

func toXmlDoc_0():
    return self.transformDocumentInterface.getDoc_0()

func getDoc_0():
    var document = getTransformInfoInterface_0().getDataDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var dataNode = getTransformDocumentInterface_0().getDoc_0().importNode_2(document.getFirstChild_0(), true)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (dataNode != null):
        getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(dataNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getTransformDocumentInterface_0().getDoc_0()

func view_0():
    while true:
        var success = XmlDocumentHelper.toString_1(getDoc_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = BasicTransformer.new().jinit_BasicTransformer_2(self.abeClientInformation, getTransformInfoInterface_0()).translate_1(success)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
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

