# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.client
class_name XmlRpcAbeLicenseRetrievalClient
extends XmlRpcAbeClient

const jinterfaces_XmlRpcAbeLicenseRetrievalClient = " "
const jclassname_XmlRpcAbeLicenseRetrievalClient = "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient"
var logUtil = null

func jfields_XmlRpcAbeLicenseRetrievalClient():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_XmlRpcAbeLicenseRetrievalClient_1(clientInfo):
    super.jinit_XmlRpcAbeClient_2(clientInfo, "LicServ.getLicense")
    self.jfields_XmlRpcAbeLicenseRetrievalClient()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_2(anyType, cryptInterface):
    while true:
        var server = getClientInfo_0().getLicenseServer_1(getServer_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "TRYING"))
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
        var xmlRpcClient = XmlRpcClient.new().jinit_XmlRpcClient_1(server)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setClient_1(xmlRpcClient)
        if JThrowable.any_pending and JThrowable.pending != null: break
        xmlRpcClient.setBasicAuthentication_2(StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashtable = getClientInfo_0().toHashtable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstr(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "CLIENT_INFO")) + J.jstrs(J.d_toString_0(hashtable))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        param.add_1(hashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = xmlRpcClient.executeWithCrypt_3(getRemoteMethod_0(), param, cryptInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstr(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "RESULT")) + J.jstrs(J.d_toString_0(result))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resultHashtable = result
        if (not AbeClientLicense.hasRequiredKeys_1(resultHashtable)):
            self.logUtil.putF_3(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "INVALID"), self, self.commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN69589 = tryAnother_1(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN69589
        if JThrowable.any_pending and JThrowable.pending != null: break
        var abeLicenseInterface = AbeClientLicense.new().jinit_AbeClientLicense_1(resultHashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstr(self.commonStrings.END) + J.jstrs(J.d_toString_0(stringBuffer))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.isOnline = true
        return abeLicenseInterface
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var e = JThrowable.take()
        self.logUtil.put_4(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "EXCEPTION_IN_CLIENT"), self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3((J.jstr(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "TRYING_OTHER_SERVERS")) + J.jstrs(ExceptionUtil.getInstance_0().getStackTrace_1(e))), self, self.commonStrings.GET)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (not J.s_startsWith_1(e.getMessage_0(), J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "HOST_NOT_RESOLVED"))):
            return tryAnother_1(anyType)
        else:
            self.isOnline = false
            JThrowable.jraise(Exception.new().jinit_Exception_1(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "HOST_NOT_RESOLVED_MSG")))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "XmlRpcException")):
        var e = JThrowable.take()
        self.logUtil.put_4(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "SERVER_REPORTED_ERROR"), self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return tryAnother_1(anyType)
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(J.jstaticof(XmlRpcAbeLicenseRetrievalClient, "UNKNOWN_ERROR"), self, self.commonStrings.GET, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return tryAnother_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

