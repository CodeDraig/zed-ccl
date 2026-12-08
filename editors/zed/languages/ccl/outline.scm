(program_definition
  name: (qualified_identifier) @name
  (":" @context group: (identifier) @context)?) @item

(subroutine_definition
  name: (qualified_identifier) @name) @item

(record_definition
  name: (qualified_identifier) @name) @item

(variable_declaration
  name: (qualified_identifier) @name) @item

(array_declaration
  name: (qualified_identifier) @name) @item

(label_directive
  "#" @name
  name: (identifier) @name) @item

(head_report_section "head" @name "report" @name) @item
(head_page_section "head" @name "page" @name) @item
(head_group_section "head" @name group: (_) @name) @item
(detail_section "detail" @name) @item
(foot_group_section "foot" @name group: (_) @name) @item
(foot_page_section "foot" @name "page" @name) @item
(foot_report_section "foot" @name "report" @name) @item
