# Generated Code Do Not Modify
# package org.allbinary.logic.java.number
class_name LongData
extends JObject

const jinterfaces_LongData = " "
const jclassname_LongData = "org.allbinary.logic.java.number.LongData"
static var MAX_LONG_LENGTH = 0
static func jget_MAX_LONG_LENGTH():
    jclinit_LongData()
    return MAX_LONG_LENGTH
static func jset_MAX_LONG_LENGTH(value):
    jclinit_LongData()
    MAX_LONG_LENGTH = value
    return value

static var jclinitstate_LongData = false
static func jclinit_LongData():
    if jclinitstate_LongData:
        return
    jclinitstate_LongData = true
    MAX_LONG_LENGTH = J.s_length_0(J.d_toString_0(Long.MAX_VALUE))

func jfields_LongData():
    return self

func jinit_LongData_0():
    jclinit_LongData()
    super.jinit_JObject_0()
    self.jfields_LongData()
    pass
    return self

