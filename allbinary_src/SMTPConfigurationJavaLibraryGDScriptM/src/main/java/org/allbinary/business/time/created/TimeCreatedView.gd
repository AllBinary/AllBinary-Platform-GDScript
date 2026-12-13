# Generated Code Do Not Modify
# package org.allbinary.business.time.created
class_name TimeCreatedView
extends JObject

const jinterfaces_TimeCreatedView = " DomNodeInterface "
const jclassname_TimeCreatedView = "org.allbinary.business.time.created.TimeCreatedView"
var timeCreated = null

func jfields_TimeCreatedView():
    return self

func jinit_TimeCreatedView_1_TimeCreated(timeCreated):
    super.jinit_JObject_0()
    self.jfields_TimeCreatedView()
    setTimeCreated_1(timeCreated)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TimeCreatedView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_TimeCreatedView()
    setTimeCreated_1(TimeCreated.new().jinit_TimeCreated_1(DomNodeHelper.getTextNodeValue_1(node)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    return ModDomHelper.createTextNode_3(document, EntryData.getInstance_0().TIMECREATED, J.d_toString_0(getTimeCreated_0()))

func getTimeCreated_0():
    return self.timeCreated

func setTimeCreated_1(timeCreated):
    self.timeCreated = timeCreated

