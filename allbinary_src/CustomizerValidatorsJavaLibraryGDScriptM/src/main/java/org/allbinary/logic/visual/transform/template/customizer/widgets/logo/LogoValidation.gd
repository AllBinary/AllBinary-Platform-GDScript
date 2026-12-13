# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
class_name LogoValidation
extends Validation

const jinterfaces_LogoValidation = " DomNodeInterface "
const jclassname_LogoValidation = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation"
var logUtil = null
var logoFileItem = null
var logoAbPath = null
var logoFile = null
var isFile = false

func jfields_LogoValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_LogoValidation_0():
    super.jinit_Validation_0()
    self.jfields_LogoValidation()
    self.isFile = false
    self.logoAbPath = null
    self.logoFile = null
    return self

func jinit_LogoValidation_1_Node(node):
    super.jinit_Validation_0()
    self.jfields_LogoValidation()
    self.isFile = false
    self.logoAbPath = AbPath.new().jinit_AbPath_2(DomSearchHelper.getNode_2(LogoData.getInstance_0().IMAGEPATH, node.getChildNodes_0()).getNodeValue_0(), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logoFile = DomSearchHelper.getNode_2(LogoData.getInstance_0().IMAGEFILENAME, node.getChildNodes_0()).getNodeValue_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_LogoValidation_1_HashMap(hashMap):
    super.jinit_Validation_0()
    self.jfields_LogoValidation()
    self.isFile = true
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    self.logoFileItem = hashMap.get_1(LogoData.getInstance_0().IMAGE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logoAbPath = AbPath.new().jinit_AbPath_2(hashMap.get_1(LogoData.getInstance_0().IMAGEPATH), StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.logoFileItem != null):
        self.logoFile = HttpRequestUtil.getInstance_0().generateFileName_1(self.logoFileItem.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("HashMap: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(hashMap))
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("\nLogoFileName: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.logoFile)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "getFormData()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        var valid = true
        var fileData = FileData.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3("LogoValidation", self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidRequired_3(J.d_toString_0(self.logoAbPath), 0, 512)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("logoPath is invalid: ") + J.jstrs(J.d_toString_0(self.logoAbPath))), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidRequired_3(self.logoFile, fileData.MINLEN, fileData.MAXLEN)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("logoFile is invalid: ") + J.jstrs(self.logoFile)), self, self.commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if self.isFile:
            if (self.logoFileItem == null):
                return false
            if ((self.logoFileItem.getSize_0() > fileData.MAXIMAGEFILESIZE) or (self.logoFileItem.getSize_0() < fileData.MINIMAGEFILESIZE)):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Image File Is Not The Right Size. ") + J.jstr(fileData.MINIMAGEFILESIZE))) + J.jstrs("< > "))) + J.jstr(fileData.MAXIMAGEFILESIZE)), self, self.commonStrings.IS_VALID)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Logo Validation: ") + J.jstr(valid)), self, self.commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Logo is not valid.")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70920 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70920
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func toHashMap_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(LogoData.getInstance_0().IMAGE, stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.logoFile != null):
        hashMap.put_2(LogoData.getInstance_0().IMAGEPATH, J.d_toString_0(self.logoAbPath))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        hashMap.put_2(LogoData.getInstance_0().IMAGEFILENAME, self.logoFile)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        hashMap.put_2(LogoData.getInstance_0().IMAGEPATH, null)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        hashMap.put_2(LogoData.getInstance_0().IMAGEFILENAME, self.logoFile)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNameValueNodes_3(document, LogoData.getInstance_0().NAME, hashMap)

func processLogoFile_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("Processing logoFile: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_toString_0(self.logoAbPath))
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(self.logoFile)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "processLogoFile()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    LogoImageFileUtil.new().jinit_LogoImageFileUtil_2(self.logoAbPath, self.logoFile).saveFiles_1(self.logoFileItem)
    if JThrowable.any_pending and JThrowable.pending != null: return

