# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data
class_name TransformHttpRequestDocument
extends JObject

const jinterfaces_TransformHttpRequestDocument = " TransformDocumentInterface "
const jclassname_TransformHttpRequestDocument = "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument"
var logUtil = null
var commonStrings = null
var baseNode = null
var document = null
static var language = "en"
static func jget_language():
    return language
static func jset_language(value):
    language = value
    return value
static var local = "US"
static func jget_local():
    return local
static func jset_local(value):
    local = value
    return value

func jfields_TransformHttpRequestDocument():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TransformHttpRequestDocument_2(pageContext, weblisketSession):
    super.jinit_JObject_0()
    self.jfields_TransformHttpRequestDocument()
    while true:
        var contentType = AcceptableResponseGenerator.getInstance_0().get_1(pageContext.getRequest_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.document = DomDocumentHelper.create_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var contentTypeNode = self.document.createElement_1(contentType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var languageTypeNode = self.document.createElement_1(TransformHttpRequestDocument.language)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var localTypeNode = self.document.createElement_1(TransformHttpRequestDocument.local)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.baseNode = localTypeNode
        languageTypeNode.appendChild_1(localTypeNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        contentTypeNode.appendChild_1(languageTypeNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.document.appendChild_1(contentTypeNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.putF_3(log_0(), self, self.commonStrings.CONSTRUCTOR)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformHttpRequestDocument_1(searchRequest):
    super.jinit_JObject_0()
    self.jfields_TransformHttpRequestDocument()
    while true:
        var contentType = searchRequest.getContentType_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.document = DomDocumentHelper.create_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var contentTypeNode = self.document.createElement_1(contentType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var languageTypeNode = self.document.createElement_1(TransformHttpRequestDocument.language)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var localTypeNode = self.document.createElement_1(TransformHttpRequestDocument.local)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.baseNode = localTypeNode
        languageTypeNode.appendChild_1(localTypeNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        contentTypeNode.appendChild_1(languageTypeNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.document.appendChild_1(contentTypeNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getBaseNode_0():
    return self.baseNode

func getDoc_0():
    return self.document

func log_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.baseNode != null):
        stringBuffer.append_1("BaseNode: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.baseNode.getNodeName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        stringBuffer.append_1("Log-Error: BaseNode is Null")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nDocument: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(XmlDocumentHelper.toString_1(self.document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

