# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
class_name AcceptableResponseUtil
extends JObject

const jinterfaces_AcceptableResponseUtil = " "
const jclassname_AcceptableResponseUtil = "org.allbinary.logic.communication.http.AcceptableResponseUtil"
var candidateVector = null
var tagNameVector = null
static var instance = null
static func jget_instance():
    jclinit_AcceptableResponseUtil()
    return instance
static func jset_instance(value):
    jclinit_AcceptableResponseUtil()
    instance = value
    return value

static var jclinitstate_AcceptableResponseUtil = false
static func jclinit_AcceptableResponseUtil():
    if jclinitstate_AcceptableResponseUtil:
        return
    jclinitstate_AcceptableResponseUtil = true
    instance = AcceptableResponseUtil.new().jinit_AcceptableResponseUtil_0()
    jstaticinit0()

func jfields_AcceptableResponseUtil():
    self.candidateVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.tagNameVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_AcceptableResponseUtil_0():
    jclinit_AcceptableResponseUtil()
    super.jinit_JObject_0()
    self.jfields_AcceptableResponseUtil()
    return self

static func getInstance_0():
    jclinit_AcceptableResponseUtil()
    return AcceptableResponseUtil.instance

static func jstaticinit0():
    TsUtil.getInstance_0().hashCode_1(AcceptableResponseFactory.getInstance_0().HTML)
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_1(index):
    return self.candidateVector.get_1(index)

func getTagName_1(index):
    return self.tagNameVector.get_1(index)

func size_0():
    return self.candidateVector.size_0()

