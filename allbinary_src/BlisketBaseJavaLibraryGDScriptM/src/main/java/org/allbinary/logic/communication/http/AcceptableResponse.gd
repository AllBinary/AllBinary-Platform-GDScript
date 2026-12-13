# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
class_name AcceptableResponse
extends JObject

const jinterfaces_AcceptableResponse = " "
const jclassname_AcceptableResponse = "org.allbinary.logic.communication.http.AcceptableResponse"
var logUtil = null
var commonStrings = null

func jfields_AcceptableResponse():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AcceptableResponse_3(candidate, tagName, index):
    super.jinit_JObject_0()
    self.jfields_AcceptableResponse()
    self.logUtil.putF_3(tagName, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var acceptableResponseUtil = AcceptableResponseUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    acceptableResponseUtil.candidateVector.addAt_2(index, candidate)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    acceptableResponseUtil.tagNameVector.addAt_2(index, tagName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

