# How the interface grows {#interface}

<rule id="grows_within_major" refs={[system.service, grows_without_breaking]}>
<must>within a major version of the interface, add only optional fields at the end of a struct, enum values, union variants, types and methods, and make anything else a new interface beside the old one</must>
</rule>

<rule id="published_documents_frozen" refs={[system.service, grows_without_breaking]}>
<must_not>change the document of a version once it is published</must_not>
<instead>raise the version and add a document beside the old ones, which a hub that checks `implements` claims keeps holding</instead>
</rule>

<rule id="clients_read_the_unknown" refs={[system.service, grows_without_breaking]}>
<must>let a client decode a value from a newer service with the service's own schema, so that it receives fields it doesn't know, enum values it doesn't know as numbers and variants it doesn't know as their tag number with their value</must>
<then>the client shows an unknown item as a generic step or skips it, treats an unknown state as `unknown`, and answers an unknown request with free text</then>
</rule>

<rule id="check_before_using_new" refs={[system.service, grows_without_breaking]}>
<must>let a client that sends a field or calls a method added in a later minor version find out first, from the facet in its session's schema, whether the service has it</must>
</rule>
