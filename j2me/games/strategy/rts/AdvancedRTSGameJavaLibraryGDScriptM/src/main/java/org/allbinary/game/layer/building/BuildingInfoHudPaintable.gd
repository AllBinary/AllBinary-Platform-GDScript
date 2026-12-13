# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
class_name BuildingInfoHudPaintable
extends SelectionHudPaintable

const jinterfaces_BuildingInfoHudPaintable = " "
const jclassname_BuildingInfoHudPaintable = "org.allbinary.game.layer.building.BuildingInfoHudPaintable"
var logUtil = null
var HEALTH = "Health:"
var productivityHud = null
var efficiencyHud = null
var healthHud = null
var maxHealthHud = null
var rtsLayer = null
var currentHealth = 0
static var instance = null
static func jget_instance():
    jclinit_BuildingInfoHudPaintable()
    return instance
static func jset_instance(value):
    jclinit_BuildingInfoHudPaintable()
    instance = value
    return value

static var jclinitstate_BuildingInfoHudPaintable = false
static func jclinit_BuildingInfoHudPaintable():
    if jclinitstate_BuildingInfoHudPaintable:
        return
    jclinitstate_BuildingInfoHudPaintable = true
    instance = BuildingInfoHudPaintable.new().jinit_BuildingInfoHudPaintable_0()

func jfields_BuildingInfoHudPaintable():
    self.logUtil = LogUtil.getInstance_0()
    self.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
    return self

static func getInstance_0():
    jclinit_BuildingInfoHudPaintable()
    return BuildingInfoHudPaintable.instance

func jinit_BuildingInfoHudPaintable_0():
    jclinit_BuildingInfoHudPaintable()
    super.jinit_SelectionHudPaintable_0()
    self.jfields_BuildingInfoHudPaintable()
    var numberStringHudFactory = NumberStringHudFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    var efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    var healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    var maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
    while true:
        var basicHudFactory = BasicHudFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basicColor = getBasicColorP_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var textX = self.textX
        var y = self.y
        productivityHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        efficiencyHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        healthHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9(self.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        maxHealthHud = BuildingNumberHud.new().jinit_BuildingNumberHud_9("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, (((int(J.s_length_0(self.HEALTH) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.productivityHud = productivityHud
    self.efficiencyHud = efficiencyHud
    self.healthHud = healthHud
    self.maxHealthHud = maxHealthHud
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var totalLength = (((int(J.s_length_0(self.HEALTH) + MathUtil.getInstance_0().getTotalDigits_1(self.currentHealth)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxHealthHud.setX_1((self.textX + MyFontProcessor.defaultStringWidth_2(font, totalLength)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setBasicColorP_1(basicColor):
    super.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.productivityHud.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.efficiencyHud.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.healthHud.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxHealthHud.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor.process_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.productivityHud.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.efficiencyHud.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.healthHud.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxHealthHud.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAnimationInterface_0().paintXY_3(graphics, self.imageX, self.y)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSelectionInfo_0():
    var buildingLayer = self.rtsLayer
    setName_1(buildingLayer.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setAnimationInterface_1(buildingLayer.getVerticleBuildAnimationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.productivityHud.set_1(buildingLayer.getProductivity_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.efficiencyHud.set_1((buildingLayer.getEfficiency_0() / 100))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentHealth = buildingLayer.getHealthInterface_0().getHealth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.healthHud.set_1(self.currentHealth)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor = self.updateMyFontProcessor
    self.maxHealthHud.set_1(buildingLayer.getHealthInterface_0().getMaxHealth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRtsLayer_1(rtsLayer):
    self.rtsLayer = rtsLayer
class BuildingNumberHud extends NumberStringHud:
    const jinterfaces_BuildingNumberHud = " "
    const jclassname_BuildingNumberHud = "org.allbinary.game.layer.building.BuildingNumberHud"
    var baseTextX = 0
    var baseY = 0
    var row = 0
    var prefixLength = 0
    var positionBeforeMeasurement = false
    
    func jfields_BuildingNumberHud():
        return self
    
    func jinit_BuildingNumberHud_9(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement):
        super.jinit_NumberStringHud_6(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
        self.jfields_BuildingNumberHud()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.baseTextX = baseTextX
        self.baseY = baseY
        self.row = row
        self.prefixLength = prefixLength
        self.positionBeforeMeasurement = positionBeforeMeasurement
        return self
    
    func updateMeasurement_1(graphics):
        if (not self.positionBeforeMeasurement):
            super.updateMeasurement_1(graphics)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var font = graphics.getFont_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.updateMaxWidth = (((int(self.baseTextX + (((int(self.prefixLength * font.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.updateMaxHeight = (((int(self.baseY + (((int(self.row * font.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if self.positionBeforeMeasurement:
            super.updateMeasurement_1(graphics)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

