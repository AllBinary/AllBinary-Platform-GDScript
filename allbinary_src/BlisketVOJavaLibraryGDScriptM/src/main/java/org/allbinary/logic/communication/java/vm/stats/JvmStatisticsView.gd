# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
class_name JvmStatisticsView
extends JvmStatisticsMapping

const jinterfaces_JvmStatisticsView = " DomNodeInterface "
const jclassname_JvmStatisticsView = "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsView"

func jfields_JvmStatisticsView():
    return self

func jinit_JvmStatisticsView_0():
    super.jinit_JvmStatisticsMapping_0()
    self.jfields_JvmStatisticsView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, JvmStatisticsData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

