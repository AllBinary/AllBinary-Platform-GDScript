# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
class_name AbTransformer
extends JObject

const jinterfaces_AbTransformer = " BasicTransformerInterface "
const jclassname_AbTransformer = "org.allbinary.logic.visual.transform.AbTransformer"
var logUtil = null
var commonStrings = null
var transformInfoInterface = null
var inputStream = null
var uriResolver = null

func jfields_AbTransformer():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AbTransformer_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_AbTransformer()
    self.transformInfoInterface = transformInfoInterface
    return self

func getTransformInfoInterface_0():
    return self.transformInfoInterface

func setInputStream_1(inputStream):
    self.inputStream = inputStream

func setURIResolver_1(uriResolver):
    self.uriResolver = uriResolver

func getInputStream_0():
    return self.inputStream

func getURIResolver_0():
    return self.uriResolver

func getStreamSource_0():
    return StreamSource.new().jinit_StreamSource_1(getInputStream_0())

func translate_1(xmlDocumentStr):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XMLLOGGING):
            self.logUtil.putF_3((J.jstrs("xml: \n") + J.jstrs(xmlDocumentStr)), self, "translate(String xmlDocumentStr)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getURIResolver_0() == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("No URIResolver"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = XslHelper.getInstance_0().translate_3(getURIResolver_0(), StreamSource.new().jinit_StreamSource_1(getInputStream_0()), StreamSource.new().jinit_StreamSource_1(StringBufferInputStream.new().jinit_StringBufferInputStream_1(xmlDocumentStr)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGING):
            self.logUtil.putF_3((J.jstrs("translated xml: ") + J.jstrs(result)), self, "translate(String xmlDocumentStr)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoObjectConfigGeneratorInterface = TransformInfoObjectConfigGeneratorFactory.getInstance_0().getInstance_1(getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68997 = transformInfoObjectConfigGeneratorInterface.process_1(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68997
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.transformInfoInterface.log_0(), self, "translate(document)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

