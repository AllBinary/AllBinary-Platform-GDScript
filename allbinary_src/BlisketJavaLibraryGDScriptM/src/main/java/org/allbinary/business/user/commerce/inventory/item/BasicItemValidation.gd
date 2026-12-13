# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name BasicItemValidation
extends Validation

const jinterfaces_BasicItemValidation = " "
const jclassname_BasicItemValidation = "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation"
var logUtil = null
var MAXWEIGHT = 14
var MAXPRICE = 14
var itemInterface = null

func jfields_BasicItemValidation():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicItemValidation_1(itemInterface):
    super.jinit_Validation_0()
    self.jfields_BasicItemValidation()
    self.itemInterface = itemInterface
    return self

func isValid_0():
    while true:
        if (((self.itemInterface.getId_0() == null) or (J.d_length_0(self.itemInterface.getId_0()) < 1)) or (J.d_length_0(self.itemInterface.getId_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getId_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getId_0()))):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getNumber_0() == null) or (J.d_length_0(self.itemInterface.getNumber_0()) < 1)) or (J.d_length_0(self.itemInterface.getNumber_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getNumber_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getNumber_0()))):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getInBaskets_0() == null) or (J.d_length_0(self.itemInterface.getInBaskets_0()) < 1)) or (J.d_length_0(self.itemInterface.getInBaskets_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getInBaskets_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getInBaskets_0()))):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getWeight_0() == null) or (J.d_length_0(self.itemInterface.getWeight_0()) < 1)) or (J.d_length_0(self.itemInterface.getWeight_0()) > self.MAXWEIGHT)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getWeight_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getWeight_0()))):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getEnabled_0() == null) or (J.d_length_0(self.itemInterface.getEnabled_0()) < 1)) or (J.d_length_0(self.itemInterface.getEnabled_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getNewOrUsed_0() == null) or (J.d_length_0(self.itemInterface.getNewOrUsed_0()) < 1)) or (J.d_length_0(self.itemInterface.getNewOrUsed_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getSummary_0() == null) or (J.d_length_0(self.itemInterface.getSummary_0()) < 1)) or (J.d_length_0(self.itemInterface.getSummary_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getDescription_0() == null) or (J.s_length_0(self.itemInterface.getDescription_0()) < 1)) or (J.s_length_0(self.itemInterface.getDescription_0()) > AbSqlData.MAXBLOB)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getKeywords_0() == null) or (J.d_length_0(self.itemInterface.getKeywords_0()) < 1)) or (J.d_length_0(self.itemInterface.getKeywords_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getCategory_0() == null) or (J.d_length_0(self.itemInterface.getCategory_0()) < 1)) or (J.d_length_0(self.itemInterface.getCategory_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getType_0() == null) or (J.d_length_0(self.itemInterface.getType_0()) < 1)) or (J.d_length_0(self.itemInterface.getType_0()) > AbSqlData.MAXSTRING)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getPrice_0() == null) or (not self.itemInterface.getPrice_0().isValid_0())):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getCustoms_0() == null) or (J.d_length_0(self.itemInterface.getCustoms_0()) < 1)) or (J.d_length_0(self.itemInterface.getCustoms_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getDownloads_0() == null) or (J.d_length_0(self.itemInterface.getDownloads_0()) < 1)) or (J.d_length_0(self.itemInterface.getDownloads_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getGroups_0() == null) or (J.d_length_0(self.itemInterface.getGroups_0()) < 1)) or (J.d_length_0(self.itemInterface.getGroups_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getOptions_0() == null) or (J.d_length_0(self.itemInterface.getOptions_0()) < 1)) or (J.d_length_0(self.itemInterface.getOptions_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getPermissions_0() == null) or (J.d_length_0(self.itemInterface.getPermissions_0()) < 1)) or (J.d_length_0(self.itemInterface.getPermissions_0()) > AbSqlData.MAXNUM)):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getSpecials_0() == null) or (J.d_length_0(self.itemInterface.getSpecials_0()) < 1)) or (J.d_length_0(self.itemInterface.getSpecials_0()) > AbSqlData.MAXNUM)):
            return false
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
        if (((self.itemInterface.getId_0() == null) or (J.d_length_0(self.itemInterface.getId_0()) < 1)) or (J.d_length_0(self.itemInterface.getId_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Id is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getId_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getId_0()))):
            stringBuffer.append_1("Id is invalid. Must be > 0.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getNumber_0() == null) or (J.d_length_0(self.itemInterface.getNumber_0()) < 1)) or (J.d_length_0(self.itemInterface.getNumber_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Number of items is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getNumber_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getNumber_0()))):
            stringBuffer.append_1("Number of items value is not a valid number.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getInBaskets_0() == null) or (J.d_length_0(self.itemInterface.getInBaskets_0()) < 1)) or (J.d_length_0(self.itemInterface.getInBaskets_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Number in baskets is invalid. Must be < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getInBaskets_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getInBaskets_0()))):
            stringBuffer.append_1("In Baskets value is not a valid number.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getWeight_0() == null) or (J.d_length_0(self.itemInterface.getWeight_0()) < 1)) or (J.d_length_0(self.itemInterface.getWeight_0()) > self.MAXWEIGHT)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Weight value is invalid. Must be < ") + J.jstr(self.MAXWEIGHT))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getWeight_0() != null) and (not stringValidationUtil.isNumber_1(self.itemInterface.getWeight_0()))):
            stringBuffer.append_1("Weight value is not a valid number.<br />")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getEnabled_0() == null) or (J.d_length_0(self.itemInterface.getEnabled_0()) < 1)) or (J.d_length_0(self.itemInterface.getEnabled_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1((J.jstrs((J.jstrs("For Sale value is invalid. Must be < ") + J.jstr(AbSqlData.MAXSTRING))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getNewOrUsed_0() == null) or (J.d_length_0(self.itemInterface.getNewOrUsed_0()) < 1)) or (J.d_length_0(self.itemInterface.getNewOrUsed_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1((J.jstrs((J.jstrs("New Or Used value is invalid. Must be < ") + J.jstr(AbSqlData.MAXSTRING))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getSummary_0() == null) or (J.d_length_0(self.itemInterface.getSummary_0()) < 1)) or (J.d_length_0(self.itemInterface.getSummary_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Summary value is invalid. Must be < ") + J.jstr(AbSqlData.MAXSTRING))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getDescription_0() == null) or (J.s_length_0(self.itemInterface.getDescription_0()) < 1)) or (J.s_length_0(self.itemInterface.getDescription_0()) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Description value is invalid. Must be < ") + J.jstr(AbSqlData.MAXBLOB))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getKeywords_0() == null) or (J.d_length_0(self.itemInterface.getKeywords_0()) < 1)) or (J.d_length_0(self.itemInterface.getKeywords_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Keywords value is invalid. Must be < ") + J.jstr(AbSqlData.MAXSTRING))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getCategory_0() == null) or (J.d_length_0(self.itemInterface.getCategory_0()) < 1)) or (J.d_length_0(self.itemInterface.getCategory_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Category value is invalid. Must be < ") + J.jstr(AbSqlData.MAXSTRING))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getType_0() == null) or (J.d_length_0(self.itemInterface.getType_0()) < 1)) or (J.d_length_0(self.itemInterface.getType_0()) > AbSqlData.MAXSTRING)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Type value is invalid. Must be < ") + J.jstr(AbSqlData.MAXSTRING))) + J.jstrs(" and > 0 characters long.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((self.itemInterface.getPrice_0() == null) or (not self.itemInterface.getPrice_0().isValid_0())):
            stringBuffer.append_1((J.jstrs((J.jstrs("Price value is invalid. Must be < ") + J.jstr(self.MAXPRICE))) + J.jstrs(" and > 0 in length.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getCustoms_0() == null) or (J.d_length_0(self.itemInterface.getCustoms_0()) < 1)) or (J.d_length_0(self.itemInterface.getCustoms_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Custom items value is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getDownloads_0() == null) or (J.d_length_0(self.itemInterface.getDownloads_0()) < 1)) or (J.d_length_0(self.itemInterface.getDownloads_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Downloadable item value is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getGroups_0() == null) or (J.d_length_0(self.itemInterface.getGroups_0()) < 1)) or (J.d_length_0(self.itemInterface.getGroups_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Group item value is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getOptions_0() == null) or (J.d_length_0(self.itemInterface.getOptions_0()) < 1)) or (J.d_length_0(self.itemInterface.getOptions_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Option item value is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getPermissions_0() == null) or (J.d_length_0(self.itemInterface.getPermissions_0()) < 1)) or (J.d_length_0(self.itemInterface.getPermissions_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Permission item value is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.itemInterface.getSpecials_0() == null) or (J.d_length_0(self.itemInterface.getSpecials_0()) < 1)) or (J.d_length_0(self.itemInterface.getSpecials_0()) > AbSqlData.MAXNUM)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Special item value is invalid. Must be number < ") + J.jstr(AbSqlData.MAXNUM))) + J.jstrs(" and > 0 digits.<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN74964 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN74964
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

