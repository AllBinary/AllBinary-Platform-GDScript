# Generated Code Do Not Modify
# package org.osgi.framework
class_name NullServiceReference
extends JObject

const jinterfaces_NullServiceReference = " "
const jclassname_NullServiceReference = "org.osgi.framework.NullServiceReference"

func jfields_NullServiceReference():
    return self

func jinit_NullServiceReference_0():
    super.jinit_JObject_0()
    self.jfields_NullServiceReference()
    return self

func getProperty_1(key):
    return NullUtil.getInstance_0().NULL_OBJECT

func getPropertyKeys_0():
    return StringUtil.getInstance_0().getArrayInstance_0()

func compareTo_1(o):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

