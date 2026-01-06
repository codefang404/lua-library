function wrap_utf8_string(str, max_chars)
  local result = {}
  local char_count = 0
  local line = {}

  for uchar in str:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
    table.insert(line, uchar)
    char_count = char_count + 1
    if char_count >= max_chars then
      table.insert(result, table.concat(line))
      line = {}
      char_count = 0
    end
  end

  if #line > 0 then
    table.insert(result, table.concat(line))
  end

  local wrapped_text = table.concat(result, "\n")
  local line_count = #result

  return wrapped_text, line_count
end

