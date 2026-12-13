# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name Points
extends JObject

const jinterfaces_Points = " PointsInterface "
const jclassname_Points = "org.allbinary.graphics.j2me.workarea.tools.Points"
var pointVector = null

func jfields_Points():
    return self

func jinit_Points_0():
    super.jinit_JObject_0()
    self.jfields_Points()
    self.pointVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.pointVector.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPoints_0():
    return self.pointVector

func addPoints_1(vector):
    self.pointVector.addAll2_1(vector)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    if (self.pointVector.size_0() > 1):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getSize_0():
    return self.pointVector.size_0()

