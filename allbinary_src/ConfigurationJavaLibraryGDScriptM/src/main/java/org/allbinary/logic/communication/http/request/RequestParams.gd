# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name RequestParams
extends JObject

const jinterfaces_RequestParams = " "
const jclassname_RequestParams = "org.allbinary.logic.communication.http.request.RequestParams"
var logUtil = null
var commonStrings = null
var map = null
var KEY = "Key: "
var VALUE = " Value: "

func jfields_RequestParams():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_RequestParams_0():
    super.jinit_JObject_0()
    self.jfields_RequestParams()
    self.logUtil.putF_3("New RequestParams Size: 0", self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RequestParams_1_HttpServletRequest(request):
    super.jinit_JObject_0()
    self.jfields_RequestParams()
    self.map = request.getParameterMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("RequestParams Size: ") + J.jstr(getMap_0().keySet_0().size_0())), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_RequestParams_1_PageContext(pageContext):
    super.jinit_JObject_0()
    self.jfields_RequestParams()
    self.map = pageContext.getRequest_0().getParameterMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("Request Params Size: ") + J.jstr(getMap_0().keySet_0().size_0())), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setMap_1(map):
    self.map = map

func getMap_0():
    return self.map

func toXmlNode_1(document):
    while true:
        var node = document.createElement_1(RequestData.REQUEST)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keys = self.map.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var keyArray = keys.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(keyArray)
        if true:
            var i = 0
            while (i < size):
                var key = keyArray[i]
                var values = self.map.get_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.KEY)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.VALUE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(values[0])
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "toXmlNode(document)")
                if JThrowable.any_pending and JThrowable.pending != null: break
                node.appendChild_1(ModDomHelper.createNameValueNodes_4(document, RequestData.PARAMETER, J.jnewstring(key), J.jnewstring(values[0])))
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode(document)", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keys = self.map.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keys.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(keyArray)
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            var key = keyArray[i]
            var values = self.map.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hashMap.put_2(J.jnewstring(key), J.jnewstring(values[0]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("RequestParams: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(self.map))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("\ntoHashMap: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(hashMap))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

