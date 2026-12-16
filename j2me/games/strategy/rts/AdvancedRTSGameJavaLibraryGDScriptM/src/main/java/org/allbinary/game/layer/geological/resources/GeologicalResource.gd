# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalResource
extends JObject

const jinterfaces_GeologicalResource = " "
const jclassname_GeologicalResource = "org.allbinary.game.layer.geological.resources.GeologicalResource"
var total_pGeologicalResource = 0
var initTotal_pGeologicalResource = 0

func jfields_GeologicalResource():
    return self

func jinit_GeologicalResource_1(initTotal):
    super.jinit_JObject_0()
    self.jfields_GeologicalResource()
    self.initTotal_pGeologicalResource = initTotal
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    setTotal_1(self.initTotal_pGeologicalResource)
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_1(value):
    var max = Integer.MAX_VALUE
    if ((((int(getTotal_0() + value) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > max):
        setTotal_1(max)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setTotal_1((((int(getTotal_0() + value) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(value):
    if ((((int(getTotal_0() - value) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0):
        setTotal_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setTotal_1((((int(getTotal_0() - value) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTotal_0():
    return self.total_pGeologicalResource

func setTotal_1(total):
    self.total_pGeologicalResource = total

