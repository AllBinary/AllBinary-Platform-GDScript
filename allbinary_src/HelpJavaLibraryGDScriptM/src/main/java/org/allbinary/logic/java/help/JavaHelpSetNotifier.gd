# Generated Code Do Not Modify
# package org.allbinary.logic.java.help
class_name JavaHelpSetNotifier
extends JObject

const jinterfaces_JavaHelpSetNotifier = " "
const jclassname_JavaHelpSetNotifier = "org.allbinary.logic.java.help.JavaHelpSetNotifier"
static var vector = null
static func jget_vector():
    jclinit_JavaHelpSetNotifier()
    return vector
static func jset_vector(value):
    jclinit_JavaHelpSetNotifier()
    vector = value
    return value

static var jclinitstate_JavaHelpSetNotifier = false
static func jclinit_JavaHelpSetNotifier():
    if jclinitstate_JavaHelpSetNotifier:
        return
    jclinitstate_JavaHelpSetNotifier = true
    vector = BasicArrayListD.new().jinit_BasicArrayListD_0()

func jfields_JavaHelpSetNotifier():
    return self

func jinit_JavaHelpSetNotifier_0():
    jclinit_JavaHelpSetNotifier()
    super.jinit_JObject_0()
    self.jfields_JavaHelpSetNotifier()
    pass
    return self

static func get_0():
    jclinit_JavaHelpSetNotifier()
    return JavaHelpSetNotifier.vector

static func isNotified_1(helpSet):
    jclinit_JavaHelpSetNotifier()
    var isNotified = false
    var url = helpSet.getHelpSetURL_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var size = JavaHelpSetNotifier.vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var urlArray = JavaHelpSetNotifier.vector.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var i = 0
        while (i < size):
            var nextURL = urlArray[i]
            if (J.s_compareTo_1(J.d_toString_0(url), J.d_toString_0(nextURL)) == 0):
                isNotified = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    JavaHelpSetNotifier.vector.add_1(url)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return isNotified

