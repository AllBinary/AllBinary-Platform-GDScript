# Generated Code Do Not Modify
# package org.allbinary.business.time.modified
class_name TimeLastModifiedView
extends JObject

const jinterfaces_TimeLastModifiedView = " DomNodeInterface "
const jclassname_TimeLastModifiedView = "org.allbinary.business.time.modified.TimeLastModifiedView"
var timeLastModified = null

func jfields_TimeLastModifiedView():
    return self

func jinit_TimeLastModifiedView_1_TimeLastModified(timeLastModified):
    super.jinit_JObject_0()
    self.jfields_TimeLastModifiedView()
    setTimeLastModified_1(timeLastModified)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TimeLastModifiedView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_TimeLastModifiedView()
    setTimeLastModified_1(TimeLastModified.new().jinit_TimeLastModified_1(DomNodeHelper.getTextNodeValue_1(node)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    return ModDomHelper.createTextNode_3(document, EntryData.getInstance_0().TIMECREATED, J.d_toString_0(getTimeLastModified_0()))

func getTimeLastModified_0():
    return self.timeLastModified

func setTimeLastModified_1(timeLastModified):
    self.timeLastModified = timeLastModified

