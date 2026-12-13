# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name XslHelper
extends JObject

const jinterfaces_XslHelper = " "
const jclassname_XslHelper = "org.allbinary.data.tree.dom.XslHelper"
var processor = null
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
    self.processor = Processor.jget_JAXP()
    return self

func getProcessor_0():
    return self.processor

func setProcessor_1(processor):
    self.processor = Objects.requireNonNull_1(processor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func newTransformerFactory_0():
    return self.processor.newTransformerFactory_0()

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
        var transformerFactory = newTransformerFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformer = transformerFactory.newTransformer_1(xsltStreamSource)
        if JThrowable.any_pending and JThrowable.pending != null: break
        transformer.transform_2(xmlStreamSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68639 = streamResult.getOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68639
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func translate_4(resolver, xsltStreamSource, xmlStreamSource, streamResult):
    while true:
        var tFactory = newTransformerFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        tFactory.setURIResolver_1(resolver)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformer = tFactory.newTransformer_1(xsltStreamSource)
        if JThrowable.any_pending and JThrowable.pending != null: break
        transformer.transform_2(xmlStreamSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69013 = streamResult.getOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69013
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
        var jreturnN69377 = J.d_toString_0(streamResult.getOutputStream_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69377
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
        var jreturnN69597 = J.d_toString_0(translate_3_StreamSource_StreamSource_StreamResult(xsltStreamSource, StreamSource.new().jinit_StreamSource_1(StringBufferInputStream.new().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(xmlDocument))), StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69597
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
        var jreturnN69903 = J.d_toString_0(translate_3_StreamSource_StreamSource_StreamResult(xsltStreamSource, xmlStreamSource, StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69903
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
        var jreturnN70160 = J.d_toString_0(translate_4(resolver, xsltStreamSource, xmlStreamSource, StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70160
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
class Processor extends JObject:
    const jinterfaces_Processor = " "
    const jclassname_Processor = "org.allbinary.data.tree.dom.Processor"
    var name = null
    var factory = null
    static var QUIXSLT_FACTORY_PROPERTY = "allbinary.xslt.quixslt.factory"
    static func jget_QUIXSLT_FACTORY_PROPERTY():
        jclinit_Processor()
        return QUIXSLT_FACTORY_PROPERTY
    static func jset_QUIXSLT_FACTORY_PROPERTY(value):
        jclinit_Processor()
        QUIXSLT_FACTORY_PROPERTY = value
        return value
    static var GAE = null
    static func jget_GAE():
        jclinit_Processor()
        return GAE
    static func jset_GAE(value):
        jclinit_Processor()
        GAE = value
        return value
    static var JAXP = null
    static func jget_JAXP():
        jclinit_Processor()
        return JAXP
    static func jset_JAXP(value):
        jclinit_Processor()
        JAXP = value
        return value
    static var JDK_XSLTC = null
    static func jget_JDK_XSLTC():
        jclinit_Processor()
        return JDK_XSLTC
    static func jset_JDK_XSLTC(value):
        jclinit_Processor()
        JDK_XSLTC = value
        return value
    static var SAXON = null
    static func jget_SAXON():
        jclinit_Processor()
        return SAXON
    static func jset_SAXON(value):
        jclinit_Processor()
        SAXON = value
        return value
    static var XALAN = null
    static func jget_XALAN():
        jclinit_Processor()
        return XALAN
    static func jset_XALAN(value):
        jclinit_Processor()
        XALAN = value
        return value
    static var QUIXSLT = null
    static func jget_QUIXSLT():
        jclinit_Processor()
        return QUIXSLT
    static func jset_QUIXSLT(value):
        jclinit_Processor()
        QUIXSLT = value
        return value
    
    static var jclinitstate_Processor = false
    static func jclinit_Processor():
        if jclinitstate_Processor:
            return
        jclinitstate_Processor = true
        GAE = Processor.named_2("GAE", "org.apache.xalan.processor.TransformerFactoryImpl")
        JAXP = Processor.new().jinit_Processor_2("JAXP", J.junsupported("Otherwise - expression - MethodReferenceExpr"))
        JDK_XSLTC = Processor.named_2("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")
        SAXON = Processor.named_2("SAXON", "net.sf.saxon.TransformerFactoryImpl")
        XALAN = Processor.named_2("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")
        QUIXSLT = Processor.new().jinit_Processor_2("QUIXSLT", J.junsupported("Otherwise - expression - MethodReferenceExpr"))
    
    func jfields_Processor():
        return self
    
    func jinit_Processor_2(name, factory):
        jclinit_Processor()
        super.jinit_JObject_0()
        self.jfields_Processor()
        self.name = name
        self.factory = factory
        return self
    
    static func named_2(name, factoryClass):
        jclinit_Processor()
        return Processor.new().jinit_Processor_2(name, J.junsupported("Otherwise - expression - LambdaExpr"))
    
    static func loadFactory_1(factoryClass):
        jclinit_Processor()
        return TransformerFactory.newInstance_2(factoryClass, JThread.currentThread_0().getContextClassLoader_0())
    
    static func newQuiXsltFactory_0():
        jclinit_Processor()
        var factoryClass = J.s_trim_0(System.getProperty_2(Processor.QUIXSLT_FACTORY_PROPERTY, ""))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if J.s_isEmpty_0(factoryClass):
            JThrowable.jraise(TransformerFactoryConfigurationError.new().jinit_TransformerFactoryConfigurationError_1((J.jstrs((J.jstrs("QuiXSLT requires a JAXP adapter on the classpath. Set ") + J.jstrs(Processor.QUIXSLT_FACTORY_PROPERTY))) + J.jstrs(" to its TransformerFactory class name."))))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return Processor.loadFactory_1(factoryClass)
    
    func newTransformerFactory_0():
        return self.factory.get_0()
    
    func toString_0():
        return self.name
class TemplatesCache extends JObject:
    const jinterfaces_TemplatesCache = " "
    const jclassname_TemplatesCache = "org.allbinary.data.tree.dom.TemplatesCache"
    var resolver = null
    var processor = null
    var templates = null
    
    func jfields_TemplatesCache():
        return self
    
    func jinit_TemplatesCache_1(resolver):
        super.jinit_JObject_0()
        self.jfields_TemplatesCache()
        self.resolver = resolver
        return self
    
    func get_1(stylesheet):
        var selected = XslHelper.getInstance_0().getProcessor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if ((self.templates == null) or not J.jsame(self.processor, selected)):
            var factory = selected.newTransformerFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            factory.setURIResolver_1(self.resolver)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.templates = factory.newTemplates_1(stylesheet.call_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.processor = selected
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.templates

