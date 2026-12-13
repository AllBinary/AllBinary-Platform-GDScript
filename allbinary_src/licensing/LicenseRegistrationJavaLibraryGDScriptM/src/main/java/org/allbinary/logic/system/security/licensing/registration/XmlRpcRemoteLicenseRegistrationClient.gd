# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration
class_name XmlRpcRemoteLicenseRegistrationClient
extends XmlRpcAbeClient

const jinterfaces_XmlRpcRemoteLicenseRegistrationClient = " "
const jclassname_XmlRpcRemoteLicenseRegistrationClient = "org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient"
var logUtil = null
var PAGE = "licenseregistrationserverssl.php"

func jfields_XmlRpcRemoteLicenseRegistrationClient():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_XmlRpcRemoteLicenseRegistrationClient_1(clientInfo):
    super.jinit_XmlRpcAbeClient_2(clientInfo, "LicenseRegistrationServer.process")
    self.jfields_XmlRpcRemoteLicenseRegistrationClient()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setServer_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_2(anyType, cryptInterface):
    while true:
        var server = getClientInfo_0().getLicenseServer_1(getServer_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "TRYING"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.appendint_1(getServer_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(SEP)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(server)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START_LABEL) + J.jstrs(J.d_toString_0(stringBuffer))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var param = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var serverUrl = getClientInfo_0().getLicenseServer_1(getServer_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var index = J.s_lastIndexOf_1(serverUrl, "/")
        if JThrowable.any_pending and JThrowable.pending != null: break
        serverUrl = (J.jstrs(J.s_substring_2(serverUrl, 0, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + J.jstrs(self.PAGE))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var xmlRpcClient = XmlRpcClient.new().jinit_XmlRpcClient_1(serverUrl)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setClient_1(xmlRpcClient)
        if JThrowable.any_pending and JThrowable.pending != null: break
        xmlRpcClient.setBasicAuthentication_2(StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashtable = anyType
        self.logUtil.putF_3((J.jstr(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "CLIENT_INFO")) + J.jstrs(J.d_toString_0(hashtable))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        param.add_1(hashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = xmlRpcClient.executeWithCrypt_3(getRemoteMethod_0(), param, cryptInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstr(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "RESULT")) + J.jstrs(J.d_toString_0(result))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.isOnline = true
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var e = JThrowable.take()
        self.logUtil.putF_3((J.jstr(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "TRYING_OTHER_SERVERS")) + J.jstrs(ExceptionUtil.getInstance_0().getStackTrace_1(e))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (not J.s_startsWith_1(e.getMessage_0(), J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "HOST_NOT_RESOLVED"))):
            return tryAnother_1(anyType)
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "HOST_NOT_RESOLVED_MSG")))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "XmlRpcException")):
        var e = JThrowable.take()
        self.logUtil.put_4(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "SERVER_REPORTED_ERROR"), self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return tryAnother_1(anyType)
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(J.jstaticof(XmlRpcRemoteLicenseRegistrationClient, "UNKNOWN_ERROR"), self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return tryAnother_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

