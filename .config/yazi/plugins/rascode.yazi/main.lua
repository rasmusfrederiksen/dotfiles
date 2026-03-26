local M = {}

function M:peek(job)
  ya.preview_code(job, { language = "json" })
end

return M