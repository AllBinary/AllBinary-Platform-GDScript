# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name DefaultListModelHelper
extends JObject

const jinterfaces_DefaultListModelHelper = " "
const jclassname_DefaultListModelHelper = "org.allbinary.input.automation.module.DefaultListModelHelper"
var defaultListModel = null
var vector = null

func jfields_DefaultListModelHelper():
    return self

func jinit_DefaultListModelHelper_0():
    super.jinit_JObject_0()
    self.jfields_DefaultListModelHelper()
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.defaultListModel = DefaultListModel.new().jinit_DefaultListModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initDefaultModelList_0():
    self.defaultListModel = DefaultListModel.new().jinit_DefaultListModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = self.vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var moduleName = self.vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.defaultListModel.addElement_1(moduleName)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getListModel_0():
    return self.defaultListModel

func add_1(string):
    self.vector.add_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(string):
    self.vector.remove_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return

