# Generated Code Do Not Modify
# package org.allbinary.logic.communication.xmlrpc
class_name XmlRpcAbeClient
extends JObject

const jinterfaces_XmlRpcAbeClient = " "
const jclassname_XmlRpcAbeClient = "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient"
var logUtil = null
var commonStrings = null
var remoteMethod = null
var clientInfo = null
var client = null
var server = 0
var start = 0
var maxServers = 0
var isDone = false
var START_SERVER = "Start With Server #"
var TRYING = "Trying Server #"
var SEP = null
var CLIENT_INFO = "Client Info: \n"
var RESULT = null
var INVALID = "License data is Invalid Trying Other Servers"
var EXCEPTION_IN_CLIENT = "Exception in client"
var SERVER_REPORTED_ERROR = "Server reported error"
var UNKNOWN_ERROR = "Unknown License Retrieval Failure"
var TRYING_OTHER_SERVERS = "IOException Trying Other Servers"
var HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved"
var HOST_NOT_RESOLVED = "Host is unresolved"
var myRandomFactory = null
static var isOnline = true
static func jget_isOnline():
    return isOnline
static func jset_isOnline(value):
    isOnline = value
    return value

func jfields_XmlRpcAbeClient():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.client = NullXmlRpcHandler.jget_NULL_XML_RPC_HANDLER()
    self.SEP = CommonLabels.getInstance_0().COLON_SEP
    self.RESULT = (J.jstrs(CommonLabels.getInstance_0().RESULT_) + J.jstrs(CommonSeps.getInstance_0().NEW_LINE))
    self.myRandomFactory = MyRandomFactory.getInstance_0()
    return self

func jinit_XmlRpcAbeClient_2(clientInfo, remoteMethod):
    super.jinit_JObject_0()
    self.jfields_XmlRpcAbeClient()
    self.remoteMethod = remoteMethod
    self.clientInfo = clientInfo
    if (clientInfo.getNumberOfLicenseServers_0() > 1):
        self.maxServers = (((int(clientInfo.getNumberOfLicenseServers_0() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.start = (((int(self.myRandomFactory.getAbsoluteNextInt_1(self.maxServers) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    elif (clientInfo.getNumberOfLicenseServers_0() == 1):
        self.maxServers = 0
        self.start = 0
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isDone = false
    self.server = self.start
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.START_SERVER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.appendint_1(getServer_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(clientInfo.getLicenseServer_1(getServer_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_1(anyType):
    ForcedLogUtil.log_2(self.commonStrings.NOT_IMPLEMENTED, self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return NullUtil.getInstance_0().NULL_OBJECT

func tryAnother_1(anyType):
    if (getServer_0() < getMaxServers_0()):
        setServer_1((((int(getServer_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        setServer_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((getServer_0() != getStart_0()) and (not isIsDone_0())):
        return get_1(anyType)
    else:
        setIsDone_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1("Tried All Servers But Still Failed"))
    return J.jnil()

func getClientInfo_0():
    return self.clientInfo

func getClient_0():
    return self.client

func setClient_1(client):
    self.client = client

func getServer_0():
    return self.server

func setServer_1(server):
    self.server = server

func getStart_0():
    return self.start

func setStart_1(start):
    self.start = start

func getMaxServers_0():
    return self.maxServers

func setMaxServers_1(maxServers):
    self.maxServers = maxServers

func isIsDone_0():
    return self.isDone

func setIsDone_1(isDone):
    self.isDone = isDone

func getRemoteMethod_0():
    return self.remoteMethod

