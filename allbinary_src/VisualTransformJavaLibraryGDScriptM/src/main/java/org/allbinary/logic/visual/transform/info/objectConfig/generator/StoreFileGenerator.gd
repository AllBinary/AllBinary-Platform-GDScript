# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
class_name StoreFileGenerator
extends TransformInfoObjectConfigGenerator

const jinterfaces_StoreFileGenerator = " "
const jclassname_StoreFileGenerator = "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator"
var logUtil = null
var commonStrings = null
var output = null
var fileAbPath = null
var file = null

func jfields_StoreFileGenerator():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_StoreFileGenerator_1(transformInfoInterface):
    super.jinit_TransformInfoObjectConfigGenerator_0()
    self.jfields_StoreFileGenerator()
    var httpTransformInfoInterface = transformInfoInterface
    var weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(weblisketSession.getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var abPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var fileName = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(InputOutputTypeData.getInstance_0().FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if stringValidationUtil.isEmpty_1(fileName):
        var transformInfoHttpStoreInterface = transformInfoInterface
        fileName = J.s_substring_1(transformInfoInterface.getName_0(), (((int(J.d_length_0(transformInfoHttpStoreInterface.getStoreName_0()) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var outputMappingHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        outputMappingHashMap.put_2(TransformInfosData.getInstance_0().PREVIEW, "Preview")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        outputMappingHashMap.put_2(TransformInfosData.getInstance_0().SMALL_PREVIEW, "SmallPreview")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        outputMappingHashMap.put_2(CommonSeps.getInstance_0().SPACE, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var replace = Replace.new().jinit_Replace_1(outputMappingHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        fileName = replace.all_1(fileName)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if stringValidationUtil.isEmpty_1(fileName):
        JThrowable.jraise(Exception.new().jinit_Exception_1("TransformInfoObjectConfigGenerator FileName Not Specified"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var tempOutput = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(InputOutputTypeData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if stringValidationUtil.isEmpty_1(tempOutput):
        tempOutput = InputOutputTypeData.getInstance_0().DEFAULT
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.output = tempOutput
    if stringValidationUtil.isEmpty_1(self.output):
        JThrowable.jraise(Exception.new().jinit_Exception_1("TransformInfoObjectConfigGenerator Output=extension Not Specified"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.output)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    abPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(abPath), J.d_toString_0(stringBuffer))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileAbPath = abPath
    self.file = AbFile.createAbFileFromAbPath_1(self.fileAbPath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("File: ") + J.jstrs(J.d_toString_0(self.fileAbPath))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_1(input):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3("Processing", self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not self.file.exists_0()):
        self.file.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if self.file.exists_0():
        var inputStream = ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(J.s_getBytes_0(input))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        FileUtil.getInstance_0().write_2(inputStream, self.file)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Could Not Create: ") + J.jstrs(J.d_toString_0(self.fileAbPath)))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3("Processed", self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().EMPTY_STRING

