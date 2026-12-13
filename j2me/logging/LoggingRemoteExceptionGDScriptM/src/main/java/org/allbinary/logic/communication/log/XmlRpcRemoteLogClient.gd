# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name XmlRpcRemoteLogClient
extends XmlRpcAbeClient

const jinterfaces_XmlRpcRemoteLogClient = " "
const jclassname_XmlRpcRemoteLogClient = "org.allbinary.logic.communication.log.XmlRpcRemoteLogClient"
var noCrypt = null

func jfields_XmlRpcRemoteLogClient():
    self.noCrypt = NoCrypt.new().jinit_NoCrypt_0()
    return self

func jinit_XmlRpcRemoteLogClient_1(clientInfo):
    super.jinit_XmlRpcAbeClient_2(clientInfo, "SSLLogServ.logUtil")
    self.jfields_XmlRpcRemoteLogClient()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_1(anyType):
    while true:
        var param = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var serverUrl = getClientInfo_0().getLicenseServer_1(getServer_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var index = J.s_lastIndexOf_1(serverUrl, "/")
        if JThrowable.any_pending and JThrowable.pending != null: break
        serverUrl = (J.jstrs(J.s_substring_2(serverUrl, 0, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + J.jstrs("logservssl.php"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var xmlRpcClient = XmlRpcClient.new().jinit_XmlRpcClient_1(serverUrl)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setClient_1(xmlRpcClient)
        if JThrowable.any_pending and JThrowable.pending != null: break
        xmlRpcClient.setBasicAuthentication_2(StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashtable = anyType
        param.add_1(hashtable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = xmlRpcClient.executeWithCrypt_3(getRemoteMethod_0(), param, self.noCrypt)
        if JThrowable.any_pending and JThrowable.pending != null: break
        System.out.println_1((J.jstrs((J.jstrs(CommonLabels.getInstance_0().RESULT_) + J.jstrs(CommonSeps.getInstance_0().NEW_LINE))) + J.jstrs(J.d_toString_0(result))))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var e = JThrowable.take()
        System.out.println_1("IOException Trying Other Servers")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (not J.s_startsWith_1(e.getMessage_0(), J.jstaticof(XmlRpcRemoteLogClient, "HOST_NOT_RESOLVED"))):
            return tryAnother_1(anyType)
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1(J.jstaticof(XmlRpcRemoteLogClient, "HOST_NOT_RESOLVED_MSG")))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "XmlRpcException")):
        var e = JThrowable.take()
        return tryAnother_1(anyType)
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return tryAnother_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

