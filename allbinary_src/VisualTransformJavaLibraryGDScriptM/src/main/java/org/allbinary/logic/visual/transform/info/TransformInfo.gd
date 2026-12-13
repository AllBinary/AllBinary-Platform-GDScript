# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfo
extends JObject

const jinterfaces_TransformInfo = " TransformInfoInterface "
const jclassname_TransformInfo = "org.allbinary.logic.visual.transform.info.TransformInfo"
var logUtil = null
var commonStrings = null
var abeClientInformation = null
var isChild = false
var name = null
var storeName = null
var objectFileName = null
var anyType = null
var objectConfigFileName = null
var objectConfigInterface = null
var template = null
var templateFileName = null
var dataFileName = null
var data = null

func jfields_TransformInfo():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    self.data = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_TransformInfo_0():
    super.jinit_JObject_0()
    self.jfields_TransformInfo()
    pass
    return self

func jinit_TransformInfo_1(name):
    super.jinit_JObject_0()
    self.jfields_TransformInfo()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfo_5(name, objectFileName, objectConfigFileName, templateFileName, dataFileName):
    super.jinit_JObject_0()
    self.jfields_TransformInfo()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setObjectFile_1(objectFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setObjectConfigFile_1(objectConfigFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTemplateFile_1(templateFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDataFile_1(dataFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func override_1(hashMap):
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aName = hashMap.get_1(transformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aName)):
        self.name = aName
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("TransformInfo properties overridden for: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\n properties: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(hashMap))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "override(HashMap hashMap)")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aStoreName = hashMap.get_1(StoreFrontData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aStoreName)):
        self.storeName = aStoreName
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aObjectFileName = hashMap.get_1(transformInfoData.OBJECTFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aObjectFileName)):
        self.objectFileName = aObjectFileName
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileAbPath = AbPath.new().jinit_AbPath_2(J.d_toString_0(stringBuffer), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aObject = hashMap.get_1(transformInfoData.OBJECT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aObject)):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("TransformInfo override view Object for: ") + J.jstrs(getName_0())), self, "override(HashMap hashMap)")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var fileDataString = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoObjectData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoObjectData.getInstance_0().ENCRYPTED_EXTENSION).get_1(AbPath.new().jinit_AbPath_2(J.d_toString_0(fileAbPath), aObject))
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (fileDataString != null):
            self.anyType = fileDataString
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(hashMap.get_1(transformInfoData.OBJECTCONFIG))):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("TransformInfo override ObjectConfig for: ") + J.jstrs(getName_0())), self, "override(HashMap hashMap)")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        setObjectConfig_1(hashMap.get_1(transformInfoData.OBJECTCONFIG))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectConfigFileName = hashMap.get_1(transformInfoData.OBJECTCONFIGFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(objectConfigFileName)):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("TransformInfo override ObjectConfig File for: ") + J.jstrs(getName_0())), self, "override(HashMap hashMap)")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        setObjectConfigFile_1(objectConfigFileName)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var type = hashMap.get_1(OutputTypeData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(type)):
        if (getObjectConfigInterface_0() == null):
            setObjectConfigInterface_1(TransformInfoObjectConfig.new().jinit_TransformInfoObjectConfig_1(self))
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        getObjectConfigInterface_0().setOutputTypeName_1(type)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aTemplateFileName = hashMap.get_1(transformInfoData.TEMPLATEFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aTemplateFileName)):
        self.templateFileName = aTemplateFileName
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aTemplate = hashMap.get_1(transformInfoData.TEMPLATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aTemplate)):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("TransformInfo override Template for: ") + J.jstrs(getName_0())), self, "override(HashMap hashMap)")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var fileDataString = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoTemplateData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION).get_1(AbPath.new().jinit_AbPath_2(J.d_toString_0(fileAbPath), aTemplate))
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not stringValidationUtil.isEmpty_1(fileDataString)):
            self.template = fileDataString
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aDataFileName = hashMap.get_1(transformInfoData.DATAFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aDataFileName)):
        self.dataFileName = aDataFileName
    if JThrowable.any_pending and JThrowable.pending != null: return
    var aData = hashMap.get_1(transformInfoData.DATA)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(aData)):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("TransformInfo override Data for: ") + J.jstrs(getName_0())), self, "override(HashMap hashMap)")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var fileDataString = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoDataData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance_0().ENCRYPTED_EXTENSION).get_1(AbPath.new().jinit_AbPath_2(J.d_toString_0(fileAbPath), aData))
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not stringValidationUtil.isEmpty_1(fileDataString)):
            self.data = fileDataString
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("Name: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(aName)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nTemp Object File: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(aObject)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nTemp Object Config File: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(getObjectConfigFilePath_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nTemp Template File: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(aTemplate)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nTemp Data File: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(aData)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nStore Name: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(aStoreName)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nObjectFile: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(getObjectFile_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("->TransformInfo")
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "TransformInfoInterface(HashMap)")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
        self.logUtil.putF_3(log_0(), self, "override")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func log_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Name: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nObject File: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.objectFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nObject Config File Path: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getObjectConfigFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nTemplate File: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.templateFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nData File: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.dataFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\nStore Name: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getObjectFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("->TransformInfo")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("TransformInfoInterface(HashMap)")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func setName_1(value):
    self.name = value

func setStoreName_1(value):
    self.storeName = value

func getStoreName_0():
    return self.storeName

func setObject_1(anyType):
    self.anyType = anyType

func setObjectFile_1(value):
    self.objectFileName = value

func setTemplate_1(value):
    self.template = value

func setTemplateFile_1(value):
    self.templateFileName = value

func setObjectConfigFileName_1(value):
    self.objectConfigFileName = value

func setObjectConfigFile_1(value):
    self.objectConfigFileName = value
    setObjectConfigInterface_1(TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(self.abeClientInformation, self, getObjectConfigFilePath_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setObjectConfig_1(value):
    var document = DomDocumentHelper.create_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setObjectConfigInterface_1(TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(self.abeClientInformation, self, document))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDataFile_1(value):
    self.dataFileName = value

func setData_1(value):
    self.data = value

func getName_0():
    return self.name

func getObject_0():
    return self.anyType

func getObjectFile_0():
    return self.objectFileName

func getTemplate_0():
    return self.template

func getTemplateFile_0():
    return self.templateFileName

func getTemplateFilePath_0():
    return AbFilePath.new().jinit_AbFilePath_1(getTemplateFile_0())

func getObjectConfigFilePath_0():
    return AbFilePath.new().jinit_AbFilePath_1(getObjectConfigFile_0())

func getDataFilePath_0():
    return AbFilePath.new().jinit_AbFilePath_1(getDataFile_0())

func getObjectConfigFile_0():
    return self.objectConfigFileName

func getData_0():
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var dataFileString = getDataFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not stringValidationUtil.isEmpty_1(dataFileString)):
        while true:
            var fileData = CryptFileReader.new().jinit_CryptFileReader_2(TransformInfoDataData.getInstance_0().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance_0().ENCRYPTED_EXTENSION).get_1(getDataFilePath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not stringValidationUtil.isEmpty_1(self.data)):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    self.logUtil.putF_3((J.jstrs("Data File overriding existing data: ") + J.jstr(getDataFilePath_0())), self, "getData()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.data = fileData
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
                self.logUtil.put_4((J.jstrs("Could Not Load Data from: ") + J.jstr(getDataFile_0())), self, "getData()", e)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        if (not stringValidationUtil.isEmpty_1(self.data)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
                self.logUtil.putF_3((J.jstrs("Data: ") + J.jstrs(XmlDocumentHelper.toString_1(DomDocumentHelper.create_1(self.data)))), self, "getData()")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("Name: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.name)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nEmpty Data For: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(dataFileString)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nPath: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(getDataFilePath_0().toFileSystemString_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "getData()")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4((J.jstrs("Could Not Preview Data: ") + J.jstrs(self.data)), self, "getData()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.data

func getDataDocument_0():
    var localData = getData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if stringValidationUtil.isEmpty_1(localData):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.putF_3("No Data So Creating New Document", self, "getDataDocument()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return DomDocumentHelper.create_0()
    else:
        var document = DomDocumentHelper.create_1(localData)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return document
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getDataFile_0():
    return self.dataFileName

func toHashMap_0():
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.OBJECTFILENAME, self.objectFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.OBJECT, self.anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.OBJECTCONFIGFILENAME, getObjectConfigFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.OBJECTCONFIG, Encoder.encode_1(J.s_getBytes_0(J.d_toString_0(getObjectConfigInterface_0()))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.TEMPLATEFILENAME, self.templateFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.TEMPLATE, self.template)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.DATAFILENAME, self.dataFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(transformInfoData.DATA, Encoder.encode_1(J.s_getBytes_0(self.data)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.objectFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(getObjectConfigFile_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(Encoder.encode_1(J.s_getBytes_0(J.d_toString_0(getObjectConfigInterface_0()))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.templateFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.template)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.dataFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(Encoder.encode_1(J.s_getBytes_0(self.data)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func getKey_0():
    return getName_0()

func setChild_0():
    self.isChild = true

func isChild_0():
    return self.isChild

func getObjectConfigInterface_0():
    return self.objectConfigInterface

func setObjectConfigInterface_1(objectConfigInterface):
    self.objectConfigInterface = objectConfigInterface

