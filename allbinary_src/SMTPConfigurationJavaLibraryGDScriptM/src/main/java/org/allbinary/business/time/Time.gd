# Generated Code Do Not Modify
# package org.allbinary.business.time
class_name JTime
extends JObject

const jinterfaces_JTime = " "
const jclassname_JTime = "org.allbinary.business.time.Time"
var timeLong = null

func jfields_JTime():
    return self

func jinit_JTime_1_String(time):
    super.jinit_JObject_0()
    self.jfields_JTime()
    self.timeLong = time
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_JTime_1_long(time):
    super.jinit_JObject_0()
    self.jfields_JTime()
    self.timeLong = time
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getLong_0():
    return self.timeLong

func getlong_0():
    return J.d_longValue_0(self.timeLong)

func toString_0():
    return J.d_toString_0(getLong_0())

