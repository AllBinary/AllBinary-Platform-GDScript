# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name AbeClientLicense
extends JObject

const jinterfaces_AbeClientLicense = " AbeLicenseInterface "
const jclassname_AbeClientLicense = "org.allbinary.logic.system.security.licensing.AbeClientLicense"
var hashtable = null
var id = null
var servers = null
var special = null
var licenseType = null

func jfields_AbeClientLicense():
    return self

func jinit_AbeClientLicense_1(hashtable):
    super.jinit_JObject_0()
    self.jfields_AbeClientLicense()
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var abeClientInformationData = AbeClientInformationData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var keyValue = hashtable.get_1(abeClientInformationData.KEY)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (keyValue != null):
        if (keyValue is String):
            self.hashtable.put_2(abeClientInformationData.KEY, keyValue)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.id = hashtable.get_1(abeClientInformationData.LICENSEID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var vector = hashtable.get_1(abeClientInformationData.LICENSESERVERS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.servers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.servers.add_1(vector.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSpecial_1(stringUtil.getNonNull_1(hashtable.get_1(abeClientInformationData.SPECIAL)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var licenseTypeString = stringUtil.getNonNull_1(hashtable.get_1(abeClientInformationData.LICENSE_TYPE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.licenseType = LicenseTypeFactory.getInstance_0().getInstance_1(licenseTypeString)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func hasRequiredKeys_1(resultHashtable):
    var abeClientInformationData = AbeClientInformationData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (((resultHashtable.containsKey_1(abeClientInformationData.LICENSEID) and resultHashtable.containsKey_1(abeClientInformationData.LICENSESERVERS)) and resultHashtable.containsKey_1(abeClientInformationData.KEY)) and resultHashtable.containsKey_1(abeClientInformationData.LICENSE_TYPE)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func hasKey_0():
    return isValid_0()

func getKey_1(keyName):
    return self.hashtable.get_1(keyName)

func getLicenseId_0():
    return self.id

func getServers_0():
    return self.servers

func isValid_0():
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not stringValidationUtil.isEmpty_1(getKey_1(AbeClientInformationData.getInstance_0().KEY))):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var BREAK = "<br/>"
    stringBuffer.append_1("License Id: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getLicenseId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BREAK)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Is Valid: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isValid_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BREAK)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("Keys: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(self.hashtable))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(BREAK)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var serverVector = getServers_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = serverVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var nextServerString = serverVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Server: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(nextServerString)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(BREAK)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func setSpecial_1(special):
    self.special = special

func getSpecial_0():
    return self.special

func getLicenseType_0():
    return self.licenseType

