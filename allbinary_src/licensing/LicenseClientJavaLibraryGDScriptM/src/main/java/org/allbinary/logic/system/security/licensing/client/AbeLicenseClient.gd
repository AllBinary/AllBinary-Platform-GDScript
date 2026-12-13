# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.client
class_name AbeLicenseClient
extends JObject

const jinterfaces_AbeLicenseClient = " "
const jclassname_AbeLicenseClient = "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient"
var logUtil = null
var commonStrings = null
var MINSERVERS = 3

func jfields_AbeLicenseClient():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AbeLicenseClient_0():
    super.jinit_JObject_0()
    self.jfields_AbeLicenseClient()
    pass
    return self

func get_1(abeClientInformation):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.new().jinit_XmlRpcAbeLicenseRetrievalClient_1(abeClientInformation)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abeLicenseInterface = xmlRpcAbeLicenseClient.get_1(null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var licenseId = abeLicenseInterface.getLicenseId_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var servers = abeLicenseInterface.getServers_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var isNewLicenseId = false
        var isBetterServerList = false
        var stringValidationUtil = StringValidationUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (stringValidationUtil.isEmpty_1(abeClientInformation.getLicenseId_0()) and (not abeClientInformation.isSameId_1(licenseId))):
            isNewLicenseId = true
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((servers.size_0() >= self.MINSERVERS) and abeClientInformation.isLargerOrDifferentServerList_1(servers)):
            isBetterServerList = true
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (isBetterServerList or isNewLicenseId):
            var initInfo = LicenseInitInfoUtil.getInstance_0().read_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            initInfo.setLicenseId_1(licenseId)
            if JThrowable.any_pending and JThrowable.pending != null: break
            initInfo.setServerList_1(servers)
            if JThrowable.any_pending and JThrowable.pending != null: break
            LicenseInitInfoUtil.getInstance_0().write_1(initInfo)
            if JThrowable.any_pending and JThrowable.pending != null: break
            abeClientInformation.init_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return abeLicenseInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

