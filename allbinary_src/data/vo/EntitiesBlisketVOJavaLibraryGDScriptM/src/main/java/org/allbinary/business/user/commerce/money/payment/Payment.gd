# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment
class_name Payment
extends JObject

const jinterfaces_Payment = " PaymentInterface DomNodeInterface "
const jclassname_Payment = "org.allbinary.business.user.commerce.money.payment.Payment"
var name = null
var expiration = null
var encryption = null
var number = null
var id = null
var type = null
var tenderType = null
var transactionType = null
var aba = null
var account = null
var accountType = null
var authorizationCode = null
var checkNumber = null
var checkType = null
var driversLicense = null
var magneticInkCheckReader = null
var isDefault = false

func jfields_Payment():
    return self

func jinit_Payment_1_HashMap(payment):
    super.jinit_JObject_0()
    self.jfields_Payment()
    self.name = payment.get_1(PaymentData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.type = payment.get_1(PaymentData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.expiration = payment.get_1(PaymentData.EXPIRATION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.encryption = payment.get_1(EntryData.getInstance_0().ENCRYPTION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.number = SuperCrypt.new().jinit_SuperCrypt_1(J.d_intValue_0(self.encryption)).decrypt_1(payment.get_1(PaymentData.NUMBER))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.id = payment.get_1(PaymentData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var def = payment.get_1(EntryData.getInstance_0().DEFAULT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ((def != null) and (J.s_compareTo_1(def, EntryData.getInstance_0().DEFAULT) == 0)):
        self.isDefault = true
    else:
        self.isDefault = false
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tenderType = payment.get_1(PaymentData.TENDERTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transactionType = payment.get_1(PaymentData.TRANSACTIONTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.aba = payment.get_1(PaymentData.ABA)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.account = payment.get_1(PaymentData.ACCOUNT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.accountType = payment.get_1(PaymentData.ACCOUNTTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.authorizationCode = payment.get_1(PaymentData.AUTHORIZATIONCODE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.checkNumber = payment.get_1(PaymentData.CHECKNUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.checkType = payment.get_1(PaymentData.CHECKTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.driversLicense = payment.get_1(PaymentData.DRIVERSLICENSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.magneticInkCheckReader = payment.get_1(PaymentData.MAGNETICINKCHECKREADER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Payment_1_ServletRequest(request):
    super.jinit_JObject_0()
    self.jfields_Payment()
    self.name = request.getParameter_1(PaymentData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.type = request.getParameter_1(PaymentData.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.expiration = request.getParameter_1(PaymentData.EXPIRATION)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.number = request.getParameter_1(PaymentData.NUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.tenderType = request.getParameter_1(PaymentData.TENDERTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transactionType = request.getParameter_1(PaymentData.TRANSACTIONTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.aba = request.getParameter_1(PaymentData.ABA)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.account = request.getParameter_1(PaymentData.ACCOUNT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.accountType = request.getParameter_1(PaymentData.ACCOUNTTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.authorizationCode = request.getParameter_1(PaymentData.AUTHORIZATIONCODE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.checkNumber = request.getParameter_1(PaymentData.CHECKNUMBER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.checkType = request.getParameter_1(PaymentData.CHECKTYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.driversLicense = request.getParameter_1(PaymentData.DRIVERSLICENSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.magneticInkCheckReader = request.getParameter_1(PaymentData.MAGNETICINKCHECKREADER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Payment_0():
    super.jinit_JObject_0()
    self.jfields_Payment()
    pass
    return self

func isValid_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var aFalse = false
    if ((self.name == null) or (J.s_compareTo_1(self.name, stringUtil.EMPTY_STRING) == 0)):
        return aFalse
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.type == null) or (J.s_compareTo_1(self.type, stringUtil.EMPTY_STRING) == 0)):
        return aFalse
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.expiration == null) or (J.s_compareTo_1(self.expiration, stringUtil.EMPTY_STRING) == 0)):
        return aFalse
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.number == null) or (J.s_compareTo_1(self.number, stringUtil.EMPTY_STRING) == 0)):
        return aFalse
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_length_0(self.number) > CreditCardType.MAXLEN):
        return aFalse
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func setTenderType_1(value):
    self.tenderType = value

func setTransactionType_1(value):
    self.transactionType = value

func setAuthorizationCode_1(value):
    self.authorizationCode = value

func setCheckType_1(value):
    self.checkType = value

func setCheckNumber_1(value):
    self.checkNumber = value

func setDriversLicense_1(value):
    self.driversLicense = value

func setMagneticInkCheckReader_1(value):
    self.magneticInkCheckReader = value

func setAba_1(value):
    self.aba = value

func setAccountType_1(value):
    self.accountType = value

func setName_1(value):
    self.name = value

func setType_1(value):
    self.type = value

func setExpiration_1(value):
    self.expiration = value

func setNumber_1(value):
    self.number = value

func getId_0():
    return self.id

func getName_0():
    return self.name

func getType_0():
    return self.type

func getExpiration_0():
    return self.expiration

func getEncryption_0():
    return self.encryption

func getNumber_0():
    return self.number

func getTenderType_0():
    return self.tenderType

func getTransactionType_0():
    return self.transactionType

func getAba_0():
    return self.aba

func getAccount_0():
    return self.account

func getAccountType_0():
    return self.accountType

func getAuthorizationCode_0():
    return self.authorizationCode

func getCheckNumber_0():
    return self.checkNumber

func getCheckType_0():
    return self.checkType

func getDriversLicense_0():
    return self.driversLicense

func getMagneticInkCheckReader_0():
    return self.magneticInkCheckReader

func getLastFour_0():
    if ((J.s_length_0(self.number) > PaymentData.MIN) and (J.s_length_0(self.number) <= PaymentData.MAX)):
        return J.s_substring_1(self.number, (((int(J.s_length_0(self.number) - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    else:
        return "Invalid #"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func isDefault_0():
    return self.isDefault

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.TYPE, self.type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.EXPIRATION, self.expiration)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.NUMBER, getLastFour_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.TENDERTYPE, self.tenderType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.TRANSACTIONTYPE, self.transactionType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.ABA, self.aba)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.ACCOUNT, self.account)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.ACCOUNTTYPE, self.accountType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.AUTHORIZATIONCODE, self.authorizationCode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.CHECKNUMBER, self.checkNumber)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.DRIVERSLICENSE, self.driversLicense)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(PaymentData.MAGNETICINKCHECKREADER, self.magneticInkCheckReader)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if self.isDefault:
        hashMap.put_2(EntryData.getInstance_0().DEFAULT, EntryData.getInstance_0().DEFAULT)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        hashMap.put_2(EntryData.getInstance_0().DEFAULT, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, PaymentData.PAYMENT, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func toXmlDoc_0():
    return J.jnil()

func view_0():
    return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    return J.jnil()

