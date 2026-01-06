function get_display_width(uchar)
  -- 全角っぽい文字（主にCJK）を判定
  if uchar:match("[\227-\233][\128-\191][\128-\191]") then
    return 2
  elseif uchar:match("[%z\1-\127]") then
    return 1
  else
    -- 他の多バイト文字も全角と仮定（ざっくり）
    return 2
  end
end

function wrap_string_by_display_width(str, max_width)
  local result = {}
  local width_count = 0
  local line = {}

  for uchar in str:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
    local w = get_display_width(uchar)
    if width_count + w > max_width then
      table.insert(result, table.concat(line))
      line = {}
      width_count = 0
    end
    table.insert(line, uchar)
    width_count = width_count + w
  end

  if #line > 0 then
    table.insert(result, table.concat(line))
  end

  local wrapped = table.concat(result, "\n")
  local line_count = #result
  return wrapped, line_count
end

