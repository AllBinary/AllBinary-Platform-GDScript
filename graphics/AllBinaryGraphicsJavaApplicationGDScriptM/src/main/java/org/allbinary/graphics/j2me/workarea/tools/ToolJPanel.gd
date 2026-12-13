# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name ToolJPanel
extends JPanel

const jinterfaces_ToolJPanel = " "
const jclassname_ToolJPanel = "org.allbinary.graphics.j2me.workarea.tools.ToolJPanel"
var arcJButton = null
var charJButton = null
var colorJList = null
var colorJPanel = null
var dottedArcJButton = null
var dottedFillArcJButton = null
var dottedFillRectJButton = null
var dottedFillRountRectJButton = null
var dottedLineJButton = null
var dottedRectButton = null
var fillArcJButton = null
var fillRectJButton = null
var fillRoundRectJButton = null
var imageJButton = null
var lineJButton = null
var rectJButton = null
var roundRectJButton = null
var stringJButton = null

func jfields_ToolJPanel():
    return self

func jinit_ToolJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_ToolJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.lineJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rectJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.arcJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stringJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.roundRectJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillArcJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRectJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRoundRectJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedLineJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedRectButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedArcJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRectJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillArcJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRountRectJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorJList = JList.new().jinit_JList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_2(17, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lineJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lineJButton.setText_1(LinesGraphicItem.getStaticName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lineJButton.addMouseListener_1(ToolJPanel.JAnon1.jnew(self).jinit_MouseAdapter_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.lineJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rectJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rectJButton.setText_1("Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rectJButton.addMouseListener_1(ToolJPanel.JAnon2.jnew(self).jinit_MouseAdapter_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.rectJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.arcJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.arcJButton.setText_1("Arc")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.arcJButton.addMouseListener_1(ToolJPanel.JAnon3.jnew(self).jinit_MouseAdapter_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.arcJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stringJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stringJButton.setText_1("String")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stringJButton.addMouseListener_1(ToolJPanel.JAnon4.jnew(self).jinit_MouseAdapter_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.stringJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charJButton.setText_1("Char")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.charJButton.addMouseListener_1(ToolJPanel.JAnon5.jnew(self).jinit_MouseAdapter_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.charJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.roundRectJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.roundRectJButton.setText_1("Round Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.roundRectJButton.addMouseListener_1(ToolJPanel.JAnon6.jnew(self).jinit_MouseAdapter_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.roundRectJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageJButton.setText_1("Image")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageJButton.addMouseListener_1(ToolJPanel.JAnon7.jnew(self).jinit_MouseAdapter_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.imageJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillArcJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillArcJButton.setText_1("Fill Arc")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillArcJButton.addMouseListener_1(ToolJPanel.JAnon8.jnew(self).jinit_MouseAdapter_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.fillArcJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRectJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRectJButton.setText_1("Fill Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRectJButton.addMouseListener_1(ToolJPanel.JAnon9.jnew(self).jinit_MouseAdapter_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.fillRectJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRoundRectJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRoundRectJButton.setText_1("Fill Rnd Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fillRoundRectJButton.addMouseListener_1(ToolJPanel.JAnon10.jnew(self).jinit_MouseAdapter_0().jfields_JAnon10())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.fillRoundRectJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedLineJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedLineJButton.setText_1("Dot Line")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedLineJButton.addMouseListener_1(ToolJPanel.JAnon11.jnew(self).jinit_MouseAdapter_0().jfields_JAnon11())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.dottedLineJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedRectButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedRectButton.setText_1("Dot Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedRectButton.addMouseListener_1(ToolJPanel.JAnon12.jnew(self).jinit_MouseAdapter_0().jfields_JAnon12())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.dottedRectButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedArcJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedArcJButton.setText_1("Dot Arc")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedArcJButton.addMouseListener_1(ToolJPanel.JAnon13.jnew(self).jinit_MouseAdapter_0().jfields_JAnon13())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.dottedArcJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRectJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRectJButton.setText_1("Dot Fill Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRectJButton.addMouseListener_1(ToolJPanel.JAnon14.jnew(self).jinit_MouseAdapter_0().jfields_JAnon14())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.dottedFillRectJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillArcJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillArcJButton.setText_1("Dot Fill Arc")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillArcJButton.addMouseListener_1(ToolJPanel.JAnon15.jnew(self).jinit_MouseAdapter_0().jfields_JAnon15())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.dottedFillArcJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRountRectJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRountRectJButton.setText_1("Dot Fill Rnd Rect")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dottedFillRountRectJButton.addMouseListener_1(ToolJPanel.JAnon16.jnew(self).jinit_MouseAdapter_0().jfields_JAnon16())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.dottedFillRountRectJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorJPanel.add_1(self.colorJList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.colorJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return

func dottedFillRountRectJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.dottedFillRountRectJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func dottedFillArcJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.dottedFillArcJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func dottedFillRectJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.dottedFillRectJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func dottedArcJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.dottedArcJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func dottedRectButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.dottedRectButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func dottedLineJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.dottedLineJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func fillRoundRectJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.fillRoundRectJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func fillRectJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.fillRectJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func fillArcJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.fillArcJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func imageJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.imageJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func roundRectJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.roundRectJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func charJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.charJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func stringJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.stringJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func arcJButtonMousePressed_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.arcJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func rectJButtonMouseClicked_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.rectJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func lineJButtonMouseClicked_1(evt):
    ToolFactory.getInstance_0().setSelectedTool_1(self.lineJButton.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends MouseAdapter:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func mouseClicked_1(evt):
        jouter.lineJButtonMouseClicked_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends MouseAdapter:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func mouseClicked_1(evt):
        jouter.rectJButtonMouseClicked_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends MouseAdapter:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func mousePressed_1(evt):
        jouter.arcJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon4 extends MouseAdapter:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        return self
    
    func mousePressed_1(evt):
        jouter.stringJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon5 extends MouseAdapter:
    const jinterfaces_JAnon5 = " "
    const jclassname_JAnon5 = "JAnon5"
    var jouter = null
    static func jnew(o):
        var r = JAnon5.new()
        r.jouter = o
        return r
    func jfields_JAnon5():
        return self
    
    func mousePressed_1(evt):
        jouter.charJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon6 extends MouseAdapter:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        return self
    
    func mousePressed_1(evt):
        jouter.roundRectJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon7 extends MouseAdapter:
    const jinterfaces_JAnon7 = " "
    const jclassname_JAnon7 = "JAnon7"
    var jouter = null
    static func jnew(o):
        var r = JAnon7.new()
        r.jouter = o
        return r
    func jfields_JAnon7():
        return self
    
    func mousePressed_1(evt):
        jouter.imageJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon8 extends MouseAdapter:
    const jinterfaces_JAnon8 = " "
    const jclassname_JAnon8 = "JAnon8"
    var jouter = null
    static func jnew(o):
        var r = JAnon8.new()
        r.jouter = o
        return r
    func jfields_JAnon8():
        return self
    
    func mousePressed_1(evt):
        jouter.fillArcJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon9 extends MouseAdapter:
    const jinterfaces_JAnon9 = " "
    const jclassname_JAnon9 = "JAnon9"
    var jouter = null
    static func jnew(o):
        var r = JAnon9.new()
        r.jouter = o
        return r
    func jfields_JAnon9():
        return self
    
    func mousePressed_1(evt):
        jouter.fillRectJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon10 extends MouseAdapter:
    const jinterfaces_JAnon10 = " "
    const jclassname_JAnon10 = "JAnon10"
    var jouter = null
    static func jnew(o):
        var r = JAnon10.new()
        r.jouter = o
        return r
    func jfields_JAnon10():
        return self
    
    func mousePressed_1(evt):
        jouter.fillRoundRectJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon11 extends MouseAdapter:
    const jinterfaces_JAnon11 = " "
    const jclassname_JAnon11 = "JAnon11"
    var jouter = null
    static func jnew(o):
        var r = JAnon11.new()
        r.jouter = o
        return r
    func jfields_JAnon11():
        return self
    
    func mousePressed_1(evt):
        jouter.dottedLineJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon12 extends MouseAdapter:
    const jinterfaces_JAnon12 = " "
    const jclassname_JAnon12 = "JAnon12"
    var jouter = null
    static func jnew(o):
        var r = JAnon12.new()
        r.jouter = o
        return r
    func jfields_JAnon12():
        return self
    
    func mousePressed_1(evt):
        jouter.dottedRectButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon13 extends MouseAdapter:
    const jinterfaces_JAnon13 = " "
    const jclassname_JAnon13 = "JAnon13"
    var jouter = null
    static func jnew(o):
        var r = JAnon13.new()
        r.jouter = o
        return r
    func jfields_JAnon13():
        return self
    
    func mousePressed_1(evt):
        jouter.dottedArcJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon14 extends MouseAdapter:
    const jinterfaces_JAnon14 = " "
    const jclassname_JAnon14 = "JAnon14"
    var jouter = null
    static func jnew(o):
        var r = JAnon14.new()
        r.jouter = o
        return r
    func jfields_JAnon14():
        return self
    
    func mousePressed_1(evt):
        jouter.dottedFillRectJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon15 extends MouseAdapter:
    const jinterfaces_JAnon15 = " "
    const jclassname_JAnon15 = "JAnon15"
    var jouter = null
    static func jnew(o):
        var r = JAnon15.new()
        r.jouter = o
        return r
    func jfields_JAnon15():
        return self
    
    func mousePressed_1(evt):
        jouter.dottedFillArcJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon16 extends MouseAdapter:
    const jinterfaces_JAnon16 = " "
    const jclassname_JAnon16 = "JAnon16"
    var jouter = null
    static func jnew(o):
        var r = JAnon16.new()
        r.jouter = o
        return r
    func jfields_JAnon16():
        return self
    
    func mousePressed_1(evt):
        jouter.dottedFillRountRectJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

