# Generated Code Do Not Modify
# package org.allbinary.gui.swing.workers
class_name JListSwingWorker
extends SwingWorker

const jinterfaces_JListSwingWorker = " "
const jclassname_JListSwingWorker = "org.allbinary.gui.swing.workers.JListSwingWorker"
var jList = null
var listModel = null

func jfields_JListSwingWorker():
    return self

func jinit_JListSwingWorker_2(jList, listModel):
    super.jinit_SwingWorker_0()
    self.jfields_JListSwingWorker()
    setJList_1(jList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setListModel_1(listModel)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func doInBackground_0():
    return J.jnil()

func done_0():
    getJList_0().setModel_1(getListModel_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getJList_0():
    return self.jList

func setJList_1(jList):
    self.jList = jList

func getListModel_0():
    return self.listModel

func setListModel_1(listModel):
    self.listModel = listModel

