# Generated Code Do Not Modify
# package org.allbinary.business.user.password
class_name Password
extends JObject

const jinterfaces_Password = " "
const jclassname_Password = "org.allbinary.business.user.password.Password"
var logUtil = null
var password = null

func jfields_Password():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_Password_1(password):
    super.jinit_JObject_0()
    self.jfields_Password()
    self.password = password
    return self

func set_1(value):
    self.password = value

func get_0():
    return self.password

func isValid_0():
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var valid = true
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VALIDATION):
            self.logUtil.putF_3((J.jstrs("Password: ") + J.jstrs(self.password)), self, commonStrings.IS_VALID)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isValidRequired_3(self.password, 6, UserData.MAXLEN)):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VALIDATION):
                self.logUtil.putF_3("Password is invalid", self, commonStrings.IS_VALID)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VALIDATIONERROR):
            self.logUtil.put_4("Failed to validate form", "Password", commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getValidationInfo_0():
    if (not StringValidationUtil.getInstance_0().isValidRequired_3(self.password, 6, UserData.MAXLEN)):
        return "Please enter a Password with more than 6 characters.<br />"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return stringUtil.EMPTY_STRING

func toVector_1(secret):
    self.password = StringUtil.getInstance_0().getNonNull_1(self.password)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var random = Random.new().jinit_Random_0().nextInt_1(SuperCrypt.KEYMAX)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(J.d_toString_0(random))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(secret)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(SuperCrypt.new().jinit_SuperCrypt_1(random).encrypt_1(self.password))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func toHashMap_1(secret):
    self.password = StringUtil.getInstance_0().getNonNull_1(self.password)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var values = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var random = Random.new().jinit_Random_0().nextInt_1(SuperCrypt.KEYMAX)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().ENCRYPTION, J.d_toString_0(random))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.SECRET, secret)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.PASSWORD, SuperCrypt.new().jinit_SuperCrypt_1(random).encrypt_1(self.password))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

