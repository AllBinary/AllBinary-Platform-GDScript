# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
class_name GraphicsAnalysisUtil
extends JObject

const jinterfaces_GraphicsAnalysisUtil = " "
const jclassname_GraphicsAnalysisUtil = "org.allbinary.input.automation.module.game.GraphicsAnalysisUtil"
static var MAX = 122
static func jget_MAX():
    return MAX
static func jset_MAX(value):
    MAX = value
    return value

func jfields_GraphicsAnalysisUtil():
    return self

func jinit_GraphicsAnalysisUtil_0():
    super.jinit_JObject_0()
    self.jfields_GraphicsAnalysisUtil()
    pass
    return self

static func getNominator_4(bufferedImage, min_x, max_x, y):
    if true:
        var index = J.d_intValue_0(max_x)
        while (index > J.d_intValue_0(min_x)):
            var colorInteger = Integer.valueOf_1(bufferedImage.getRGB_2(index, J.d_intValue_0(y)))
            if JThrowable.any_pending and JThrowable.pending != null: return 0.0
            var automaticCacheInterface = ColorCacheFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return 0.0
            var colorCacheable = automaticCacheInterface.get_1(colorInteger)
            if JThrowable.any_pending and JThrowable.pending != null: return 0.0
            var color = colorCacheable.getColor_0()
            if JThrowable.any_pending and JThrowable.pending != null: return 0.0
            if (((color.getRed_0() < GraphicsAnalysisUtil.MAX) and (color.getGreen_0() < GraphicsAnalysisUtil.MAX)) and (color.getBlue_0() < GraphicsAnalysisUtil.MAX)):
                pass
            else:
                return (index - J.d_intValue_0(min_x))
            if JThrowable.any_pending and JThrowable.pending != null: return 0.0
            index = (((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    return 0.0

