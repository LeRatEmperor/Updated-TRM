INJECTOR.Name = "injector_base"
INJECTOR.SWEP = nil
INJECTOR.Attachments = {}
INJECTOR.AttachmentSlot = nil
INJECTOR.AttachmentType = nil

INJECTOR.Slot = nil
INJECTOR.SlotCategory = {}

local function findAttInjectSlot(injector , weapon)
    --find by name
    if injector.AttachmentType and injector.AttachmentType == "Name" and injector.AttachmentSlot then
        for slot , att in pairs(weapon.Attachments) do
            if att and att.Name and att.Name == injector.AttachmentSlot then
                return slot
            end
        end
    end

    --find by category
    if injector.AttachmentType and injector.AttachmentType == "Category" and injector.AttachmentSlot then
        for slot , att in pairs(weapon.Attachments) do
            if att and att.Category then
                if table.HasValue(att.Category,injector.AttachmentSlot) then
                    return slot
                end
            end
        end
    end


    return false
end
function INJECTOR:Inject(weapon)
    if self.Attachments then
        self:AttachmentsInject(weapon)
    end

    if self.Slot then
        self:SlotInject(weapon)
    end

    self:Stats(weapon)
    
end

function INJECTOR:AttachmentsInject(weapon)
    local slot = findAttInjectSlot(self, weapon)
    if not slot then return  end
    if not weapon.Attachments[slot] then
        weapon.Attachments[slot] = {
            Name = self.Name or self.ClassName ,
        }
    end
    if not weapon.Attachments[slot].Category then
        weapon.Attachments[slot].Category = {}
    end

    for _ , className in ipairs(self.Attachments) do
        table.insert(weapon.Attachments[slot].Category,className)
    end

end

function INJECTOR:SlotInject(weapon)
    local _table = {
        Name = self.Slot ,
        Category = self.SlotCategory ,
    }

    table.insert(weapon.Attachments , _table)
end

function INJECTOR:Stats(weapon)
    
end

