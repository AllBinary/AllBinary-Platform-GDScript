# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalResource
extends JObject

const jinterfaces_GeologicalResource = " "
const jclassname_GeologicalResource = "org.allbinary.game.layer.geological.resources.GeologicalResource"
var total = 0
var initTotal = 0

func jfields_GeologicalResource():
    return self

func jinit_GeologicalResource_1(initTotal):
    super.jinit_JObject_0()
    self.jfields_GeologicalResource()
    self.initTotal = initTotal
    init_0()
    if JThrowable.pending != null: return self
    return self

func init_0():
    setTotal_1(self.initTotal)
    if JThrowable.pending != null: return

func add_1(value):
    var max = Integer.MAX_VALUE
    if (J.jint(getTotal_0() + value) > max):
        setTotal_1(max)
        if JThrowable.pending != null: return
    else:
        setTotal_1(J.jint(getTotal_0() + value))
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

func remove_1(value):
    if (J.jint(getTotal_0() - value) < 0):
        setTotal_1(0)
        if JThrowable.pending != null: return
    else:
        setTotal_1(J.jint(getTotal_0() - value))
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

func getTotal_0():
    return self.total

func setTotal_1(total):
    self.total = total

