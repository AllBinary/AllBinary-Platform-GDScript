# Generated Code Do Not Modify
# package org.allbinary.logic.java.help
class_name JavaHelpUtil
extends JObject

const jinterfaces_JavaHelpUtil = " "
const jclassname_JavaHelpUtil = "org.allbinary.logic.java.help.JavaHelpUtil"
var logUtil = null
var point = null
var dimension = null
var contextSensitiveHelpActionEvent = null
var commonStrings = null
static var instance = null
static func jget_instance():
    jclinit_JavaHelpUtil()
    return instance
static func jset_instance(value):
    jclinit_JavaHelpUtil()
    instance = value
    return value

static var jclinitstate_JavaHelpUtil = false
static func jclinit_JavaHelpUtil():
    if jclinitstate_JavaHelpUtil:
        return
    jclinitstate_JavaHelpUtil = true
    instance = JavaHelpUtil.new().jinit_JavaHelpUtil_0()

func jfields_JavaHelpUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.point = Point.new().jinit_Point_2(0, 0)
    self.dimension = Dimension.new().jinit_Dimension_2(640, 480)
    self.contextSensitiveHelpActionEvent = ActionEvent.new().jinit_ActionEvent_3(JLabel.new().jinit_JLabel_0(), ActionEvent.ACTION_FIRST, null)
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_JavaHelpUtil()
    return JavaHelpUtil.instance

func jinit_JavaHelpUtil_0():
    jclinit_JavaHelpUtil()
    super.jinit_JObject_0()
    self.jfields_JavaHelpUtil()
    pass
    return self

func getHelpSet_1_String(filePath):
    while true:
        var helpSetURI = File.new().jinit_File_1(filePath).toURI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helpSetURL = helpSetURI.toURL_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67668 = getHelpSet_1_URL(helpSetURL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67668
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, JavaHelpUtil.getInstance_0(), "set", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getHelpSet_1_URL(url):
    while true:
        var jreturnN67858 = HelpSet.new().jinit_HelpSet_2(null, url)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67858
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, JavaHelpUtil.getInstance_0(), "set", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func show_1(helpSet):
    while true:
        var helpBroker = helpSet.createHelpBroker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        helpBroker.setLocation_1(self.point)
        if JThrowable.any_pending and JThrowable.pending != null: break
        helpBroker.setSize_1(self.dimension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        CSH.DisplayHelpFromSource.new().jinit_DisplayHelpFromSource_1(helpBroker).actionPerformed_1(self.contextSensitiveHelpActionEvent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3("CSH Action", JavaHelpUtil.getInstance_0(), "show")
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, JavaHelpUtil.getInstance_0(), "show", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    jclinit_JavaHelpUtil()
    while true:
        var javaHelpUtil = JavaHelpUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        javaHelpUtil.show_1(javaHelpUtil.getHelpSet_1_String("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

