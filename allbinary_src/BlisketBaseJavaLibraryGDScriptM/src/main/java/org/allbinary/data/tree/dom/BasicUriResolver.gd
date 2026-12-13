# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name BasicUriResolver
extends JObject

const jinterfaces_BasicUriResolver = " URIResolver "
const jclassname_BasicUriResolver = "org.allbinary.data.tree.dom.BasicUriResolver"
var logUtil = null
var uriResolverStrings = null
var extension = null

func jfields_BasicUriResolver():
    self.logUtil = LogUtil.getInstance_0()
    self.uriResolverStrings = URIResolverStrings.getInstance_0()
    return self

func jinit_BasicUriResolver_1(extension):
    super.jinit_JObject_0()
    self.jfields_BasicUriResolver()
    self.extension = extension
    return self

func getExtension_0():
    return self.extension

func resolve_2(href, base):
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(href)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abPath = AbFilePath.new().jinit_AbFilePath_1(J.d_toString_0(stringBuffer))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XMLLOGGING):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.uriResolverStrings.ATTEMPT)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(href)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.uriResolverStrings.BASE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(base)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.uriResolverStrings.NEW_PATH)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(abPath))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.uriResolverStrings.NOTE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.uriResolverStrings.URL_GLOBAL)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.uriResolverStrings.REQUIRED_EXTENSION)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.extension)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.uriResolverStrings.RESOLVE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68946 = StreamSource.new().jinit_StreamSource_1(CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoTemplateData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION).getInputStream_1(abPath))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68946
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "TransformerException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(TransformerException.new().jinit_TransformerException_1(e))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toString_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.uriResolverStrings.IMPORT_URL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69408 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69408
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return "BasicUriResolver - Does not work without webapp path should be changed"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

