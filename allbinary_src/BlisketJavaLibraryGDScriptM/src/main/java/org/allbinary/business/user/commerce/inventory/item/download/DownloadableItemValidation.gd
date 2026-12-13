# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
class_name DownloadableItemValidation
extends Validation

const jinterfaces_DownloadableItemValidation = " "
const jclassname_DownloadableItemValidation = "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation"
var logUtil = null
var downloadableItem = null

func jfields_DownloadableItemValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DownloadableItemValidation_1(downloadableItem):
    super.jinit_Validation_0()
    self.jfields_DownloadableItemValidation()
    self.downloadableItem = downloadableItem
    return self

func isValid_0():
    while true:
        if (((self.downloadableItem.getId_0() == null) or (J.d_length_0(self.downloadableItem.getId_0()) < 1)) or (J.d_length_0(self.downloadableItem.getId_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.downloadableItem.getId_0() != null) and (not StringValidationUtil.getInstance_0().isNumber_1(self.downloadableItem.getId_0()))):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getSystem_0() == null) or (J.d_length_0(self.downloadableItem.getSystem_0()) < 1)) or (J.d_length_0(self.downloadableItem.getSystem_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getPlatform_0() == null) or (J.d_length_0(self.downloadableItem.getPlatform_0()) < 1)) or (J.d_length_0(self.downloadableItem.getPlatform_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getSpecialName_0() == null) or (J.d_length_0(self.downloadableItem.getSpecialName_0()) < 0)) or (J.d_length_0(self.downloadableItem.getSpecialName_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getVersion_0() == null) or (J.d_length_0(self.downloadableItem.getVersion_0()) < 1)) or (J.d_length_0(self.downloadableItem.getVersion_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getChanges_0() == null) or (J.d_length_0(self.downloadableItem.getChanges_0()) < 1)) or (J.d_length_0(self.downloadableItem.getChanges_0()) > AbSqlData.MAXBLOB)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem.getSize_0() == null):
            return false
        else:
            var size = J.d_toString_0(self.downloadableItem.getSize_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.s_length_0(size) < 1) or (J.s_length_0(size) > AbSqlData.MAXNUM)):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem.getValidTime_0() == null):
            return false
        else:
            var size = J.d_toString_0(self.downloadableItem.getValidTime_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.s_length_0(size) < 1) or (J.s_length_0(size) > AbSqlData.MAXNUM)):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem.getRetries_0() == null):
            return false
        else:
            var size = J.d_toString_0(self.downloadableItem.getRetries_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.s_length_0(size) < 1) or (J.s_length_0(size) > AbSqlData.MAXNUM)):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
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
        if (((self.downloadableItem.getId_0() == null) or (J.d_length_0(self.downloadableItem.getId_0()) < 1)) or (J.d_length_0(self.downloadableItem.getId_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1("Id is invalid. Must be number < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXNUM)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 digits.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.downloadableItem.getId_0() != null) and (not StringValidationUtil.getInstance_0().isNumber_1(self.downloadableItem.getId_0()))):
            stringBuffer.append_1("Id is invalid. Must be > 0.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getSystem_0() == null) or (J.d_length_0(self.downloadableItem.getSystem_0()) < 1)) or (J.d_length_0(self.downloadableItem.getSystem_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1("System value is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXSTRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters long.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getPlatform_0() == null) or (J.d_length_0(self.downloadableItem.getPlatform_0()) < 1)) or (J.d_length_0(self.downloadableItem.getPlatform_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1("Platform value is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXSTRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters long.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getSpecialName_0() == null) or (J.d_length_0(self.downloadableItem.getSpecialName_0()) < 0)) or (J.d_length_0(self.downloadableItem.getSpecialName_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1("Special Name value is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXSTRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters long.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getVersion_0() == null) or (J.d_length_0(self.downloadableItem.getVersion_0()) < 1)) or (J.d_length_0(self.downloadableItem.getVersion_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1("Version value is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXSTRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and > 0 characters long.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.downloadableItem.getChanges_0() == null) or (J.d_length_0(self.downloadableItem.getChanges_0()) < 0)) or (J.d_length_0(self.downloadableItem.getChanges_0()) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1("Changes value is invalid. Must be < ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.appendint_1(AbSqlData.MAXBLOB)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" and >= 0 characters long.<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem.getSize_0() == null):
            stringBuffer.append_1("File Size is null")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var size = J.d_toString_0(self.downloadableItem.getSize_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.s_length_0(size) < 1) or (J.s_length_0(size) > AbSqlData.MAXNUM)):
                stringBuffer.append_1("File Size is invalid. Must be number < ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendint_1(AbSqlData.MAXNUM)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" and > 0 digits.<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem.getValidTime_0() == null):
            stringBuffer.append_1("Valid Time is null")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var size = J.d_toString_0(self.downloadableItem.getValidTime_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.s_length_0(size) < 1) or (J.s_length_0(size) > AbSqlData.MAXNUM)):
                stringBuffer.append_1("Valid Time is invalid. Must be number < ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendint_1(AbSqlData.MAXNUM)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" and > 0 digits.<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.downloadableItem.getRetries_0() == null):
            stringBuffer.append_1("Retries is null")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var size = J.d_toString_0(self.downloadableItem.getRetries_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.s_length_0(size) < 1) or (J.s_length_0(size) > AbSqlData.MAXNUM)):
                stringBuffer.append_1("Retries is invalid. Must be number < ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendint_1(AbSqlData.MAXNUM)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" and > 0 digits.<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71954 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71954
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

