;; extends

; (class_declaration  (modifiers ["public" "private" "protected"] @keyword.modifier.access.java))
; (method_declaration (modifiers ["public" "private" "protected"] @keyword.modifier.access.java))
; (field_declaration  (modifiers ["public" "private" "protected"] @keyword.modifier.access.java))

; ["public" "private" "protected"] @keyword.modifier.access
["public"]    @keyword.modifier.access.public
["private"]   @keyword.modifier.access.private
["protected"] @keyword.modifier.access.private
["final" "abstract" "static"]    @keyword.modifier.special
