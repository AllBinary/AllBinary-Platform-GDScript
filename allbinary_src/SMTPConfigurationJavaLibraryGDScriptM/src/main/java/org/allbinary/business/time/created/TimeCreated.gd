# Generated Code Do Not Modify
# package org.allbinary.business.time.created
class_name TimeCreated
extends JTime

const jinterfaces_TimeCreated = " "
const jclassname_TimeCreated = "org.allbinary.business.time.created.TimeCreated"

func jfields_TimeCreated():
    return self

func jinit_TimeCreated_1_String(time):
    super.jinit_JTime_1(Long.parseLong_1(time))
    self.jfields_TimeCreated()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TimeCreated_1_long(time):
    super.jinit_JTime_1(time)
    self.jfields_TimeCreated()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

