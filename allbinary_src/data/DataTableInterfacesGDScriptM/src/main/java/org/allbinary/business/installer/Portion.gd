# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name Portion
extends JObject

const jinterfaces_Portion = " "
const jclassname_Portion = "org.allbinary.business.installer.Portion"
var current = null
var total = null

func jfields_Portion():
    return self

func jinit_Portion_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_Portion()
    self.current = hashMap.get_1("current")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.total = hashMap.get_1("total")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getCurrent_0():
    return self.current

func getTotal_0():
    return self.total

