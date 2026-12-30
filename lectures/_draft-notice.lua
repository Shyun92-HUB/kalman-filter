-- 강의 노트 맨 위에 "수정 중" 표시를 넣는 필터 (_metadata.yml 에서 모든 강의에 적용)
-- 수정이 끝난 강의는 _metadata.yml 의 review-done 목록에 파일 이름을 적으면 표시가 사라짐
function Pandoc(doc)
  local name = pandoc.path.filename(quarto.doc.input_file):gsub("%.[^.]+$", "")
  for _, item in ipairs(doc.meta["review-done"] or {}) do
    if pandoc.utils.stringify(item) == name then
      return doc
    end
  end
  local title = "🚧 수정 중인 강의 노트"
  local text = "강의 내용을 정리한 초안을 한 강씩 검토하며 고치고 있습니다. 내용이 바뀌거나 틀린 부분이 있을 수 있습니다."
  if name == "index" then   -- 강의 목록 페이지
    title = "🚧 강의 노트 수정 중"
    text = "초안을 한 강씩 검토하며 고치고 있습니다. 강의 맨 위에 수정 중 표시가 있으면 아직 검토가 끝나지 않은 노트입니다."
  end
  doc.blocks:insert(1, pandoc.RawBlock("html",
    '<div class="draft-notice" role="note">\n<p class="draft-notice-title">' .. title ..
    '</p>\n<p>' .. text .. '</p>\n</div>'))
  return doc
end
