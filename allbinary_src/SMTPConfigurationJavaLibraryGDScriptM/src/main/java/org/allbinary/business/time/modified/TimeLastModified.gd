# Generated Code Do Not Modify
# package org.allbinary.business.time.modified
class_name TimeLastModified
extends JTime

const jinterfaces_TimeLastModified = " "
const jclassname_TimeLastModified = "org.allbinary.business.time.modified.TimeLastModified"

func jfields_TimeLastModified():
    return self

func jinit_TimeLastModified_1_String(time):
    super.jinit_JTime_1(Long.parseLong_1(time))
    self.jfields_TimeLastModified()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TimeLastModified_1_long(time):
    super.jinit_JTime_1(time)
    self.jfields_TimeLastModified()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

