# Generated Code Do Not Modify
# package views
class_name HttpComponentView
extends TransformInfoHttpComposite

const jinterfaces_HttpComponentView = " TransformInterface "
const jclassname_HttpComponentView = "views.HttpComponentView"
var logUtil = null
var abeClientInformation = null
var domNodeInterfaceVector = null
var transformDocumentInterface = null
var NO_TYPE = 0

func jfields_HttpComponentView():
    self.logUtil = LogUtil.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_HttpComponentView_1(transformInfoInterface):
    super.jinit_TransformInfoHttpComposite_1(transformInfoInterface)
    self.jfields_HttpComponentView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.domNodeInterfaceVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTransformDocumentInterface_1(TransformHttpRequestDocumentFactory.getInstance_2(getPageContext_0(), getWeblisketSession_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return self.NO_TYPE

func getTransformDocumentInterface_0():
    return self.transformDocumentInterface

func setTransformDocumentInterface_1(transformDocumentInterface):
    self.transformDocumentInterface = transformDocumentInterface

func addDomNodeInterface_1(domNodeInterface):
    self.domNodeInterfaceVector.add_1(domNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlDoc_0():
    while true:
        var size = self.domNodeInterfaceVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var domNodeInterface = self.domNodeInterfaceVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.transformDocumentInterface.getBaseNode_0().appendChild_1(domNodeInterface.toXmlNode_1(self.transformDocumentInterface.getDoc_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68901 = getTransformDocumentInterface_0().getDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68901
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlDoc()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getDoc_0():
    var document = getTransformInfoInterface_0().getDataDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = DomNodeHelper.getFirstChildElement_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (node != null):
        var dataNode = getTransformDocumentInterface_0().getDoc_0().importNode_2(node, true)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (dataNode != null):
            getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(dataNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getTransformDocumentInterface_0().getDoc_0()

func view_0():
    while true:
        toXmlDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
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

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

