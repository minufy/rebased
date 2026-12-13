return function (Scene)
    function Scene:add(o)
        local group_name = tostring(o)
        if self.objects[group_name] == nil then
            self.objects[group_name] = {}
        end
        o.world = self
        table.insert(self.objects[group_name], o)
        return o
    end

    function Scene:find_first(group_name)
        local group = self.objects[group_name]
        if group and #group >= 1 then
            return group[1]
        end
        return nil
    end
end
