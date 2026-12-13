# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
class_name XmlDocumentHelper
extends JObject

const jinterfaces_XmlDocumentHelper = " "
const jclassname_XmlDocumentHelper = "org.allbinary.data.tree.dom.document.XmlDocumentHelper"
var logUtil = null
var INDENT_NUMBER = "indent-number"
var indent = 0
var ignoreDeclaration = false
static var instance = null
static func jget_instance():
    jclinit_XmlDocumentHelper()
    return instance
static func jset_instance(value):
    jclinit_XmlDocumentHelper()
    instance = value
    return value

static var jclinitstate_XmlDocumentHelper = false
static func jclinit_XmlDocumentHelper():
    if jclinitstate_XmlDocumentHelper:
        return
    jclinitstate_XmlDocumentHelper = true
    instance = XmlDocumentHelper.new().jinit_XmlDocumentHelper_0()

func jfields_XmlDocumentHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_XmlDocumentHelper()
    return XmlDocumentHelper.instance

func jinit_XmlDocumentHelper_0():
    jclinit_XmlDocumentHelper()
    super.jinit_JObject_0()
    self.jfields_XmlDocumentHelper()
    init_2(4, true)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_2(indent, ignoreDeclaration):
    self.indent = indent
    self.ignoreDeclaration = ignoreDeclaration

func createTransformer_2(indent, ignoreDeclaration):
    var booleanFactory = BooleanFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformerFactory = XslHelper.getInstance_0().newTransformerFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        transformerFactory.setAttribute_2(self.INDENT_NUMBER, indent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IllegalArgumentException")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformer = transformerFactory.newTransformer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    transformer.setOutputProperty_2(OutputKeys.ENCODING, CharacterSetData.getInstance_0().UTF_8)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    transformer.setOutputProperty_2(OutputKeys.OMIT_XML_DECLARATION, (booleanFactory.YES if ignoreDeclaration else booleanFactory.NO))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    transformer.setOutputProperty_2(OutputKeys.INDENT, booleanFactory.YES)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return transformer

func createTransformer_0():
    var currentIndent = 0
    var currentIgnoreDeclaration = false
    if true:
        var jguardN68041 = JMonitor.acquire(self)
        currentIndent = self.indent
        currentIgnoreDeclaration = self.ignoreDeclaration
        jguardN68041.release()
    return createTransformer_2(currentIndent, currentIgnoreDeclaration)

func format_1(xmlString):
    return formatWithTransformer_2(xmlString, createTransformer_0())

func formatWithTransformer_2(xmlString, transformer):
    var src = InputSource.new().jinit_InputSource_1(StringReader.new().jinit_StringReader_1(xmlString))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DocumentBuilderFactory.newInstance_0().newDocumentBuilder_0().parse_1(src)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var out = StringWriter.new().jinit_StringWriter_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    transformer.transform_2(DOMSource.new().jinit_DOMSource_1(document), StreamResult.new().jinit_StreamResult_1(out))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(out)

static func toString_1(document):
    jclinit_XmlDocumentHelper()
    while true:
        var domSource = DOMSource.new().jinit_DOMSource_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var byteArrayOutputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streamResult = StreamResult.new().jinit_StreamResult_1(byteArrayOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var copyTransformerFactory = XslHelper.getInstance_0().newTransformerFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var copyTransformer = copyTransformerFactory.newTransformer_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        copyTransformer.transform_2(domSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68982 = J.d_toString_0(byteArrayOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68982
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

