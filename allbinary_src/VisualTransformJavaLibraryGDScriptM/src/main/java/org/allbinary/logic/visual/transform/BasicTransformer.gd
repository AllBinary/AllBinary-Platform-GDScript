# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
class_name BasicTransformer
extends AbTransformer

const jinterfaces_BasicTransformer = " "
const jclassname_BasicTransformer = "org.allbinary.logic.visual.transform.BasicTransformer"
var logUtil = null
var streamUtil = null
var abeClientInformation = null

func jfields_BasicTransformer():
    self.logUtil = LogUtil.getInstance_0()
    self.streamUtil = StreamUtil.getInstance_0()
    return self

func jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface):
    super.jinit_AbTransformer_1(transformInfoInterface)
    self.jfields_BasicTransformer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation = abeClientInformation
    setTemplateAsInputStream_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setEncryptedTemplateFileAsInputStream_1(file):
    var outputStream = null
    var inputStream = null
    while true:
        outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        inputStream = AbFileInputStream.createFromAbFile_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        outputStream = self.streamUtil.get_3(inputStream, outputStream, J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abCrypt = AbCrypt.new().jinit_AbCrypt_2(self.DESEDE, AbKeys.getInstance_0().getKey_2(self.abeClientInformation, file.getAbsolutePath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var decrypted = abCrypt.decrypt_1(outputStream.toByteArray_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Decrypted Template: \n") + J.jstr(J.jnewstring(decrypted))), self, "setEncryptedTemplateFileAsInputStream(file)")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        setInputStream_1(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(decrypted))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setURIResolver_1(BasicUriResolver.new().jinit_BasicUriResolver_1(TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1("Failed to get Encrypted File: ")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(file.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(" \nName:")
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(file.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, "setEncryptedTemplateFileAsInputStream()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if true:
        self.streamUtil.close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.streamUtil.close_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setEncryptedTemplateAsInputStream_0():
    var outputStream = null
    var inputStream = null
    while true:
        outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        inputStream = ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(J.d_getBytes_0(getTransformInfoInterface_0().getTemplate_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        outputStream = self.streamUtil.get_3(inputStream, outputStream, J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abCrypt = AbCrypt.new().jinit_AbCrypt_2(self.DESEDE, AbKeys.getInstance_0().getKey_2(self.abeClientInformation, getTransformInfoInterface_0().getName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var decrypted = abCrypt.decrypt_1(outputStream.toByteArray_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3((J.jstrs("Decrypted Template: \n") + J.jstrs(J.d_toString_0(decrypted))), self, "setEncryptedTemplateAsInputStream()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        setInputStream_1(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(decrypted))
        if JThrowable.any_pending and JThrowable.pending != null: break
        setURIResolver_1(BasicUriResolver.new().jinit_BasicUriResolver_1(TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4((J.jstrs("Failed to set with template: ") + J.jstr(getTransformInfoInterface_0().getTemplateFilePath_0())), self, "setEncryptedTemplateFileAsInputStream()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if true:
        self.streamUtil.close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.streamUtil.close_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTemplateAsInputStream_0():
    var inputStream = null
    var outputStream = null
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
            self.logUtil.putF_3(getTransformInfoInterface_0().log_0(), self, "setTemplateAsInputStream()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoTemplateData = TransformInfoTemplateData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var pathUtil = PathUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getTransformInfoInterface_0().getTemplateFilePath_0() != null):
            var extension = pathUtil.getExtensionWithAbPath_1(getTransformInfoInterface_0().getTemplateFilePath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var filePath = pathUtil.getWithoutExtensionWithAbPath_1(getTransformInfoInterface_0().getTemplateFilePath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
                self.logUtil.putF_3(getTransformInfoInterface_0().log_0(), self, "setTemplateAsInputStream()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(extension, transformInfoTemplateData.UNCRYPTED_EXTENSION) == 0):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(filePath)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(transformInfoTemplateData.ENCRYPTED_EXTENSION)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var encFile = AbFile.createAbFile_1(J.d_toString_0(stringBuffer))
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
                    self.logUtil.putF_3(getTransformInfoInterface_0().log_0(), self, "setTemplateAsInputStream()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
                    stringBuffer = StringMaker.new().jinit_StringMaker_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("Encrypted Template File isFile=")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.appendboolean_1(encFile.isFile_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1("\nEncTemplateFilePath: ")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(encFile.getPath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "setTemplateAsInputStream()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if encFile.isFile_0():
                    setEncryptedTemplateFileAsInputStream_1(encFile)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return
                else:
                    var file = AbFile.createAbFileFromAbPath_1(getTransformInfoInterface_0().getTemplateFilePath_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
                        self.logUtil.putF_3(getTransformInfoInterface_0().log_0(), self, "setTemplateAsInputStream()")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
                        self.logUtil.putF_3((J.jstrs("Template File isFile=") + J.jstr(file.isFile_0())), self, "setTemplateAsInputStream()")
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if file.isFile_0():
                        inputStream = AbFileInputStream.createFromAbFile_1(file)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        outputStream = self.streamUtil.get_3(inputStream, outputStream, J.jnewarray(16384, 0))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
                            self.logUtil.putF_3((J.jstrs("Template: ") + J.jstrs(J.d_toString_0(outputStream))), self, "getTemplateAsInputStream()")
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        setInputStream_1(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(outputStream.toByteArray_0()))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        setURIResolver_1(BasicUriResolver.new().jinit_BasicUriResolver_1(transformInfoTemplateData.UNCRYPTED_EXTENSION))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        return
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(extension, transformInfoTemplateData.ENCRYPTED_EXTENSION) == 0):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(filePath)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(transformInfoTemplateData.ENCRYPTED_EXTENSION)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var file = AbFile.createAbFile_1(J.d_toString_0(stringBuffer))
                if JThrowable.any_pending and JThrowable.pending != null: break
                if file.isFile_0():
                    setEncryptedTemplateFileAsInputStream_1(file)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("View Template File Type Is Not Recognized: ") + J.jstr(getTransformInfoInterface_0().getTemplateFilePath_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            setEncryptedTemplateAsInputStream_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4("Failed to get Template Data", self, "setTemplateAsInputStream()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if true:
        self.streamUtil.close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.streamUtil.close_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    JThrowable.jraise(Exception.new().jinit_Exception_1("Error setTemplateAsInputStream()"))
    return

