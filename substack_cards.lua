--[[
Card view for post lists: small cover on the right; title, subtitle,
author · reading time and Kindle progress on the left.
Items are regular Menu items with an extra `card` table.
]]

local Blitbuffer = require("ffi/blitbuffer")
local CenterContainer = require("ui/widget/container/centercontainer")
local Device = require("device")
local Font = require("ui/font")
local FrameContainer = require("ui/widget/container/framecontainer")
local Geom = require("ui/geometry")
local GestureRange = require("ui/gesturerange")
local HorizontalGroup = require("ui/widget/horizontalgroup")
local HorizontalSpan = require("ui/widget/horizontalspan")
local ImageWidget = require("ui/widget/imagewidget")
local InputContainer = require("ui/widget/container/inputcontainer")
local LeftContainer = require("ui/widget/container/leftcontainer")
local LineWidget = require("ui/widget/linewidget")
local Menu = require("ui/widget/menu")
local ProgressWidget = require("ui/widget/progresswidget")
local Size = require("ui/size")
local TextBoxWidget = require("ui/widget/textboxwidget")
local TextWidget = require("ui/widget/textwidget")
local UIManager = require("ui/uimanager")
local VerticalGroup = require("ui/widget/verticalgroup")
local VerticalSpan = require("ui/widget/verticalspan")
local logger = require("logger")
local Screen = Device.screen

local Card = InputContainer:extend{
    entry = nil,
    menu = nil,
    dimen = nil,
}

local function textBox(text, face, width, max_h, opts)
    opts = opts or {}
    local w = TextBoxWidget:new{
        text = text, face = face, width = width, bold = opts.bold,
        fgcolor = opts.fgcolor or Blitbuffer.COLOR_BLACK,
    }
    if max_h and w:getSize().h > max_h then
        w:free()
        w = TextBoxWidget:new{
            text = text, face = face, width = width, bold = opts.bold,
            fgcolor = opts.fgcolor or Blitbuffer.COLOR_BLACK,
            height = max_h, height_adjust = true, height_overflow_show_ellipsis = true,
        }
    end
    return w
end

function Card:init()
    self.ges_events = {
        TapSelect = { GestureRange:new{ ges = "tap", range = self.dimen } },
        HoldSelect = { GestureRange:new{ ges = "hold", range = self.dimen } },
    }
    local c = self.entry.card or {}
    local pad = Screen:scaleBySize(10)
    local inner_h = self.dimen.h - 2 * pad
    if c.plain then
        self[1] = FrameContainer:new{
            width = self.dimen.w, height = self.dimen.h,
            padding = pad, margin = 0, bordersize = 0, background = Blitbuffer.COLOR_WHITE,
            LeftContainer:new{
                dimen = Geom:new{ w = self.dimen.w - 2 * pad, h = inner_h },
                textBox(c.title or "", Font:getFace("smallinfofont"), self.dimen.w - 2 * pad, inner_h),
            },
        }
        return
    end
    local cover_w = math.floor(inner_h * 1.2)
    local text_w = self.dimen.w - 3 * pad - cover_w

    local cover
    if c.cover then
        local ok, img = pcall(function()
            local w = ImageWidget:new{ file = c.cover, width = cover_w, height = inner_h, scale_factor = 0 }
            w:_render()
            return w
        end)
        if ok and img then
            local s = img:getSize()
            cover = FrameContainer:new{
                width = s.w + 2 * Size.border.thin, height = s.h + 2 * Size.border.thin,
                margin = 0, padding = 0, bordersize = Size.border.thin, img,
            }
            self.menu._has_cover_images = true
        else
            logger.warn("Substack: cover failed", c.cover, img)
        end
    end
    if not cover then
        cover = FrameContainer:new{
            width = cover_w, height = inner_h, margin = 0, padding = 0,
            bordersize = Size.border.thin, color = Blitbuffer.COLOR_LIGHT_GRAY,
            VerticalSpan:new{ width = 0 },
        }
    end

    local small = Font:getFace("x_smallinfofont")
    local meta = c.meta and TextWidget:new{
        text = c.meta, face = small, max_width = text_w, fgcolor = Blitbuffer.COLOR_DARK_GRAY,
    }

    local progress_row
    local label = TextWidget:new{ text = c.status_text or "", face = small, fgcolor = Blitbuffer.COLOR_DARK_GRAY }
    if c.percent then
        local bar_w = math.floor(text_w * 0.45)
        progress_row = HorizontalGroup:new{
            align = "center",
            ProgressWidget:new{ width = bar_w, height = Screen:scaleBySize(7), percentage = c.percent },
            HorizontalSpan:new{ width = pad },
            label,
        }
    else
        progress_row = label
    end

    local fixed_h = (meta and meta:getSize().h or 0) + progress_row:getSize().h + Screen:scaleBySize(6)
    local free_h = math.max(0, inner_h - fixed_h)
    local title = textBox(c.title or "", Font:getFace("smallinfofontbold"), text_w,
        math.floor(free_h * (c.subtitle and 0.6 or 1)), { bold = true })
    local column = VerticalGroup:new{ align = "left", title }
    local remaining = free_h - title:getSize().h
    if c.subtitle and remaining > 0 then
        local sub = textBox(c.subtitle, Font:getFace("x_smallinfofont"), text_w, remaining,
            { fgcolor = Blitbuffer.COLOR_DARK_GRAY })
        if sub:getSize().h <= remaining then table.insert(column, sub) else sub:free() end
    end
    if meta then table.insert(column, meta) end
    table.insert(column, VerticalSpan:new{ width = Screen:scaleBySize(6) })
    table.insert(column, progress_row)

    self[1] = FrameContainer:new{
        width = self.dimen.w, height = self.dimen.h,
        padding = pad, margin = 0, bordersize = 0,
        background = Blitbuffer.COLOR_WHITE,
        HorizontalGroup:new{
            align = "center",
            LeftContainer:new{ dimen = Geom:new{ w = text_w, h = inner_h }, column },
            HorizontalSpan:new{ width = pad },
            CenterContainer:new{ dimen = Geom:new{ w = cover_w, h = inner_h }, cover },
        },
    }
end

function Card:onTapSelect()
    self.menu:onMenuSelect(self.entry)
    return true
end

function Card:onHoldSelect()
    self.menu:onMenuHold(self.entry)
    return true
end

local CardMenu = Menu:extend{
    items_per_page = 5,
}

function CardMenu:updateItems(select_number, no_recalculate_dimen)
    local old_dimen = self.dimen and self.dimen:copy()
    self.layout = {}
    self.item_group:clear()
    self.page_info:resetLayout()
    self.return_button:resetLayout()
    self.content_group:resetLayout()
    self:_recalculateDimen(no_recalculate_dimen)

    self._has_cover_images = false
    local line_h = Size.line.thin
    local card_dimen = self.item_dimen:copy()
    card_dimen.h = card_dimen.h - line_h
    local offset = (self.page - 1) * self.perpage
    for idx = 1, self.perpage do
        local index = offset + idx
        local entry = self.item_table[index]
        if entry == nil then break end
        entry.idx = index
        if index == self.itemnumber then select_number = idx end
        local card = Card:new{ entry = entry, menu = self, dimen = card_dimen:copy(), show_parent = self.show_parent }
        table.insert(self.item_group, card)
        table.insert(self.item_group, LineWidget:new{
            dimen = Geom:new{ w = card_dimen.w, h = line_h },
            background = Blitbuffer.COLOR_LIGHT_GRAY,
        })
        table.insert(self.layout, { card })
    end

    self:updatePageInfo(select_number)
    self:mergeTitleBarIntoLayout()

    self.show_parent.dithered = self._has_cover_images
    UIManager:setDirty(self.show_parent, function()
        local refresh_dimen = old_dimen and old_dimen:combine(self.dimen) or self.dimen
        return "ui", refresh_dimen, self.show_parent.dithered
    end)
end

return CardMenu
