# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
class_name DomDocumentHelper
extends JObject

const jinterfaces_DomDocumentHelper = " "
const jclassname_DomDocumentHelper = "org.allbinary.data.tree.dom.document.DomDocumentHelper"

func jfields_DomDocumentHelper():
    return self

func jinit_DomDocumentHelper_0():
    super.jinit_JObject_0()
    self.jfields_DomDocumentHelper()
    pass
    return self

static func init_0():
    var commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.setProperty_2("jdk.xml.maxElementDepth", commonPhoneStrings.ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.setProperty_2("jdk.xml.xpathExprOpLimit", commonPhoneStrings.ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.setProperty_2("jdk.xml.xpathTotalOpLimit", commonPhoneStrings.ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var LIMIT = "500000"
    System.setProperty_2("jdk.xml.maxGeneralEntitySizeLimit", LIMIT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.setProperty_2("jdk.xml.totalEntitySizeLimit", LIMIT)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func create_0():
    while true:
        var factory = DocumentBuilderFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var builder = factory.newDocumentBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var document = builder.newDocument_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return document
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func create_1_InputStream(inputStream):
    while true:
        var factory = DocumentBuilderFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var builder = factory.newDocumentBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var document = builder.parse_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return document
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func create_1_String(xmlString):
    while true:
        var factory = DocumentBuilderFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var builder = factory.newDocumentBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var document = builder.parse_1(StringBufferInputStream.new().jinit_StringBufferInputStream_1(xmlString))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return document
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

