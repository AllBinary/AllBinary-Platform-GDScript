# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name XslHelper
extends JObject

const jinterfaces_XslHelper = " "
const jclassname_XslHelper = "org.allbinary.data.tree.dom.XslHelper"
static var instance = null
static func jget_instance():
    jclinit_XslHelper()
    return instance
static func jset_instance(value):
    jclinit_XslHelper()
    instance = value
    return value

static var jclinitstate_XslHelper = false
static func jclinit_XslHelper():
    if jclinitstate_XslHelper:
        return
    jclinitstate_XslHelper = true
    instance = XslHelper.new().jinit_XslHelper_0()

func jfields_XslHelper():
    return self

static func getInstance_0():
    jclinit_XslHelper()
    return XslHelper.instance

func jinit_XslHelper_0():
    jclinit_XslHelper()
    super.jinit_JObject_0()
    self.jfields_XslHelper()
    pass
    return self

func translate_3_StreamSource_StreamSource_StreamResult(xsltStreamSource, xmlStreamSource, streamResult):
    while true:
        var transformerFactory = TransformerFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformer = transformerFactory.newTransformer_1(xsltStreamSource)
        if JThrowable.any_pending and JThrowable.pending != null: break
        transformer.transform_2(xmlStreamSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN66404 = streamResult.getOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN66404
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func translate_4(resolver, xsltStreamSource, xmlStreamSource, streamResult):
    while true:
        var tFactory = TransformerFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        tFactory.setURIResolver_1(resolver)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformer = tFactory.newTransformer_1(xsltStreamSource)
        if JThrowable.any_pending and JThrowable.pending != null: break
        transformer.transform_2(xmlStreamSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN66792 = streamResult.getOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN66792
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func translateTemplate_2(templates, xmlStreamSource):
    while true:
        var outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streamResult = StreamResult.new().jinit_StreamResult_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        templates.newTransformer_0().transform_2(xmlStreamSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67156 = J.d_toString_0(streamResult.getOutputStream_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67156
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func translate_2_StreamSource_Document(xsltStreamSource, xmlDocument):
    while true:
        var outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67376 = J.d_toString_0(translate_3_StreamSource_StreamSource_StreamResult(xsltStreamSource, StreamSource.new().jinit_StreamSource_1(StringBufferInputStream.new().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(xmlDocument))), StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67376
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func translate_2_StreamSource_StreamSource(xsltStreamSource, xmlStreamSource):
    while true:
        var outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67682 = J.d_toString_0(translate_3_StreamSource_StreamSource_StreamResult(xsltStreamSource, xmlStreamSource, StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67682
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func translate_3_URIResolver_StreamSource_StreamSource(resolver, xsltStreamSource, xmlStreamSource):
    while true:
        var outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67939 = J.d_toString_0(translate_4(resolver, xsltStreamSource, xmlStreamSource, StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67939
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func export__3(outputFile, xsltFilePath, xmlDocument):
    while true:
        outputFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        translate_3_StreamSource_StreamSource_StreamResult(StreamSource.new().jinit_StreamSource_1(xsltFilePath), StreamSource.new().jinit_StreamSource_1(StringBufferInputStream.new().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(xmlDocument))), StreamResult.new().jinit_StreamResult_1(outputFile))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

