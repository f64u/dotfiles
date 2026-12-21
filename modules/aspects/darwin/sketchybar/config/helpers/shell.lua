-- `text` as one shell word, for names that come from outside.
return {
  quote = function(text)
    return "'" .. tostring(text):gsub("'", [['\'']]) .. "'"
  end,
}
