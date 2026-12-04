# Widget definitions and areas {#model}

One widget model powers Home, project overviews and contextual side or bar areas such as
beside a conversation. Modules contribute widget definitions as data and never draw a
dashboard of their own.

<term id="widget_definition" aliases={["widget definition", "widget"]}>
A module-contributed summary unit declaring its identity, supported presentation forms,
grid size and resize bounds, optional column heights, area compatibility tags, required
context capabilities, typed configuration schema, availability predicate and renderer.
</term>

<term id="widget_area" aliases={["widget area"]}>
A named region of a view declaring the widget kinds it accepts, the context capabilities
it provides and one or more zones (column, row or 12-column grid) with their allowed forms.
</term>

<term id="widget_form" aliases={["widget form"]}>
The presentation style a zone assigns to a widget: `card` (block in a grid or column),
`line` (compact row), `chip` (pill in a bar that opens its card in a popover), `tile`
(compact square glyph) or `row` (full-width strip when an active item expands).
</term>

<rule id="widgets_declared_as_data" refs={[system.module, widgets.one_widget_model]}>
<must>contribute live summaries as [widget definitions](#widgets.model.widget_definition) with their forms, 12-column grid size and min/max resize limits, `fits` tags (defaulting to `dashboard`), `needs` context requirements and typed configuration fields, rather than adding standalone overview pages</must>
</rule>

<rule id="shared_placement_verdict" refs={[system.kit, widgets.one_widget_model]}>
<must>allow a widget in a [widget area](#widgets.model.widget_area) and zone only when the area accepts what the widget fits, provides every context capability the widget needs, and the zone permits at least one [widget form](#widgets.model.widget_form) the widget draws (and enough columns for its minimum width), returning a plain-language reason whenever refused</must>
</rule>

<rule id="area_picks_form" refs={[system.kit, widgets.one_widget_model]}>
<must>choose each placed widget's [widget form](#widgets.model.widget_form) from the forms its zone allows unless the person picks another permitted form, opening a chip's or tile's card in a popover on press unless the widget is marked interactive</must>
</rule>

<rule id="grow_zones" refs={[system.kit, widgets.one_widget_model]}>
<when>a widget in a zone with `grow` enabled reports that it has active work requiring attention</when>
<must>expand that widget to a full-width `row` form while the condition holds and return it to its zone form once resolved</must>
</rule>

<rule id="live_and_available_widgets" refs={[system.kit, quiet_ui]}>
<must>offer a widget only while its availability predicate holds (the hub exposes what it reads), omit empty widgets in areas configured to hide them, and display warning or danger marks on chips and tiles only for unusual states</must>
</rule>

<rule id="multiple_instances" refs={[system.kit, widgets.one_widget_model]}>
<must>permit placing a widget more than once (with a distinct placement identifier and JSON configuration per instance) only when the [widget definition](#widgets.model.widget_definition) explicitly allows multiple instances</must>
</rule>
