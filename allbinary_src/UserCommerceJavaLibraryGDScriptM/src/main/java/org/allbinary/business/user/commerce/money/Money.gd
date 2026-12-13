# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money
class_name Money
extends JObject

const jinterfaces_Money = " "
const jclassname_Money = "org.allbinary.business.user.commerce.money.Money"
var units = null
var DEFAULT_CURRENCY = "USD"

func jfields_Money():
    return self

func jinit_Money_1_Money(money):
    super.jinit_JObject_0()
    self.jfields_Money()
    self.units = money.getUnits_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Money_0():
    super.jinit_JObject_0()
    self.jfields_Money()
    self.units = 0
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Money_1_String(usDollarStr):
    super.jinit_JObject_0()
    self.jfields_Money()
    if ((usDollarStr != null) and StringValidationUtil.getInstance_0().isNumber_1(usDollarStr)):
        self.units = convertUsdToUnits_1(usDollarStr)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Money_1_long(units):
    super.jinit_JObject_0()
    self.jfields_Money()
    self.units = units
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    if (((self.units != null) and (J.d_longValue_0(self.units) > 0)) and (J.d_longValue_0(self.units) < Long.MAX_VALUE)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func add_1_Money(moreMoney):
    add_1_String(J.d_toString_0(moreMoney))
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_1_String(usDollarStr):
    self.units = (J.d_longValue_0(self.units) + convertUsdToUnits_1(usDollarStr))
    if JThrowable.any_pending and JThrowable.pending != null: return

func subtract_1(usDollarStr):
    self.units = (J.d_longValue_0(self.units) - convertUsdToUnits_1(usDollarStr))
    if JThrowable.any_pending and JThrowable.pending != null: return

func multiply_1_Float(multiplier):
    self.units = J.d_longValue_0(float((J.d_longValue_0(self.units) * J.d_floatValue_0(multiplier))))
    if JThrowable.any_pending and JThrowable.pending != null: return

func multiply_1_int(multiplier):
    self.units = (J.d_longValue_0(self.units) * multiplier)
    if JThrowable.any_pending and JThrowable.pending != null: return

func convertUnitsTo_1(currency):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_compareTo_1(currency, self.DEFAULT_CURRENCY) == 0):
        var dollar = (J.d_longValue_0(self.units) / 100)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var cents = (J.d_longValue_0(self.units) - ((dollar * 100)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(J.d_toString_0(dollar))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(AbPathData.getInstance_0().EXTENSION_SEP)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (cents < 10):
            stringBuffer.append_1(CommonPhoneStrings.getInstance_0().ZERO)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(J.d_toString_0(cents))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func convertUsdToUnits_1(usDollarStr):
    var localUnit = 0
    var index = J.s_indexOf_1(usDollarStr, AbPathData.getInstance_0().EXTENSION_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var dollarStr = stringUtil.EMPTY_STRING
    var centsStr = stringUtil.EMPTY_STRING
    if (index < 1):
        dollarStr = J.jnewstring(usDollarStr)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        centsStr = "00"
    else:
        dollarStr = J.jnewstring(J.s_substring_2(usDollarStr, 0, index))
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        centsStr = J.jnewstring(J.s_substring_1(usDollarStr, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    localUnit = J.d_longValue_0((J.d_longValue_0(dollarStr) * 100))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    localUnit = (localUnit + J.d_longValue_0(centsStr))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return localUnit

func getUnits_0():
    return J.d_longValue_0(self.units)

func getUnitsLong_0():
    return self.units

func toString_0():
    return J.jnewstring(convertUnitsTo_1(self.DEFAULT_CURRENCY))

