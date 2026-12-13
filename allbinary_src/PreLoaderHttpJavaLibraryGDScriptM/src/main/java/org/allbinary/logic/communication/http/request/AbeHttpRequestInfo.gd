# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name AbeHttpRequestInfo
extends JObject

const jinterfaces_AbeHttpRequestInfo = " "
const jclassname_AbeHttpRequestInfo = "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo"
var NAME = "AbeHttpRequestInfo"
var abeHttpRequestInfoData = null
var commonSeps = null
var httpUserAgent = null
var remoteAddress = null
var remoteHost = null
var remoteHostByAddr = null
var remotePort = null
var requestedFilePath = null

func jfields_AbeHttpRequestInfo():
    self.abeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    return self

func jinit_AbeHttpRequestInfo_1_HashMap(hashMap):
    super.jinit_JObject_0()
    self.jfields_AbeHttpRequestInfo()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.httpUserAgent = stringUtil.getNonNull_1(hashMap.get_1(self.abeHttpRequestInfoData.HTTP_USER_AGENT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remoteAddress = stringUtil.getNonNull_1(hashMap.get_1(self.abeHttpRequestInfoData.REMOTE_ADDRESS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remoteHost = stringUtil.getNonNull_1(hashMap.get_1(self.abeHttpRequestInfoData.REMOTE_HOST))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remoteHostByAddr = stringUtil.getNonNull_1(hashMap.get_1(self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remotePort = stringUtil.getNonNull_1(hashMap.get_1(self.abeHttpRequestInfoData.REMOTE_PORT))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.requestedFilePath = stringUtil.getNonNull_1(hashMap.get_1(self.abeHttpRequestInfoData.REQUEST_FILE_PATH))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AbeHttpRequestInfo_1_HttpServletRequest(httpServletRequest):
    super.jinit_JObject_0()
    self.jfields_AbeHttpRequestInfo()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.httpUserAgent = stringUtil.EMPTY_STRING
    var enumuration = httpServletRequest.getHeaderNames_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while enumuration.hasMoreElements_0():
        var key = enumuration.nextElement_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var value = httpServletRequest.getHeader_1(key)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (J.s_indexOf_1(key, "user") >= 0):
            self.httpUserAgent = (J.jstrs((J.jstrs((J.jstrs("key: ") + J.jstrs(key))) + J.jstrs(" value: "))) + J.jstrs(value))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remoteHostByAddr = stringUtil.EMPTY_STRING
    self.remoteAddress = httpServletRequest.getRemoteAddr_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remoteHost = httpServletRequest.getRemoteHost_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.requestedFilePath = httpServletRequest.getServletPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.remotePort = Integer.toString_1(httpServletRequest.getRemotePort_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.abeHttpRequestInfoData.HTTP_USER_AGENT, self.httpUserAgent)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.abeHttpRequestInfoData.REMOTE_ADDRESS, self.remoteAddress)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.abeHttpRequestInfoData.REMOTE_HOST, self.remoteHost)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, self.remoteHostByAddr)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.abeHttpRequestInfoData.REMOTE_PORT, self.remotePort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.abeHttpRequestInfoData.REQUEST_FILE_PATH, self.requestedFilePath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.httpUserAgent)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.remoteAddress)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.remoteHost)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.remoteHostByAddr)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.remotePort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(self.requestedFilePath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

func toString_0():
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.NAME).append_1(self.commonSeps.COLON_SEP).append_1(self.abeHttpRequestInfoData.HTTP_USER_AGENT).append_1(self.commonSeps.COLON_SEP).append_1(self.httpUserAgent).append_1(self.commonSeps.SPACE).append_1(self.abeHttpRequestInfoData.REMOTE_ADDRESS).append_1(self.commonSeps.COLON_SEP).append_1(self.remoteAddress).append_1(self.commonSeps.SPACE).append_1(self.abeHttpRequestInfoData.REMOTE_HOST).append_1(self.commonSeps.COLON_SEP).append_1(self.remoteHost).append_1(self.commonSeps.SPACE).append_1(self.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS).append_1(self.commonSeps.COLON_SEP).append_1(self.remoteHostByAddr).append_1(self.commonSeps.SPACE).append_1(self.abeHttpRequestInfoData.REMOTE_PORT).append_1(self.commonSeps.COLON_SEP).append_1(self.remotePort).append_1(self.commonSeps.SPACE).append_1(self.abeHttpRequestInfoData.REQUEST_FILE_PATH).append_1(self.commonSeps.COLON_SEP).append_1(self.requestedFilePath))

