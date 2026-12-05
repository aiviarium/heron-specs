# Blobs {#blobs}

Files by id and SHA-256. The backend keeps what each blob is and whose; the
[blob store](#system.blob_store) keeps the bytes by their hash, so blobs with the same bytes
share them.

<term id="blob">
A file: its UUIDv7 id, its name of 1 to 255 bytes without `/` or NUL, its content type, its
size, the SHA-256 of its bytes, who put it, the plugin that put it, if any, and when.
</term>

<rule id="blob_size_limit" refs="system.server">
<must>refuse a blob larger than the server's limit, 256 MiB unless the operator sets another, before and while its bytes arrive</must>
</rule>

<rule id="blob_checked" refs="system.server">
<must>refuse a blob whose bytes don't match the size or the SHA-256 the caller gave, keeping nothing of it</must>
</rule>

<rule id="bytes_before_record" refs="system.blob_store">
<must>hold a blob's bytes, complete, under their hash before the write that records the [blob](#storage.blobs.blob) commits</must>
<then>nobody reads a blob whose bytes are missing or half written</then>
</rule>

<rule id="ranged_reads" refs="system.blob_store">
<must>read the bytes of a hash from an offset, for a length or to the end, and refuse an offset past the end as out of range</must>
</rule>

<rule id="bytes_shared" refs="system.blob_store">
<must>keep one copy of the bytes for every blob with the same hash, writing the same bytes again changing nothing</must>
</rule>

<rule id="delete_last_bytes" refs="system.server">
<must>delete a blob's record, then its bytes once no other blob's record has their hash, and never while a put of the same bytes waits to be recorded</must>
</rule>

<rule id="partial_bytes_swept" refs="system.blob_store">
<must>remove the bytes of a put that never completed after an hour</must>
</rule>

<rule id="blob_reads_checked" refs="system.server">
<must>answer a blob the caller may not read as [not found](#storage.backend.outcomes.not_found): it may read the blobs it put, a plugin those it put, the administrators any, and others as the app the blob is attached to allows</must>
</rule>
