<howto id="define_an_api" @display="Define an API with an example">
An `api` declares the operations a service offers, each an `op` with typed parameters
and a result. Examples on an op are checked against its types, and the docs show each
one as a request and its response.

<step id="declare_types">
Declare the types the op takes and returns with `type`, and each error it can
return with `error`, its HTTP status first, as `error(404)`, and its message as its
`title`.
</step>

<step id="declare_the_op">
Declare the `api` with its binding, `@http(base_path = …)`, and each op with its
method and path, its parameters and its [result_type], and `@throws` for its errors.
</step>

<step id="add_examples">
Give the op an `example` per case a reader needs to see: its parameters by name, and either
`returns` or `throws`.

<example id="pets_api" @display="An API with examples">
```heron
import("std/types@2", "std/http@2")

Pet: type {
  id: String
  name: String
}

PetNotFound: error(404) {
  title = "No pet has the id {id}."
  id: String
}

pets: service {
  @throws(PetNotFound)
  get_pet(id: String): call(Pet) {
    | Returns one pet by its id.

    found: example {
      id = "p1"
      returns = Pet(id = "p1", name = "Rex")
    }

    missing: example {
      id = "p9"
      throws = PetNotFound(id = "p9")
    }
  }
}

pets_http: http.binding(pets, base_path = "/v1") {
  get_pet = get("/pets/:id", id = path())
}
```
</example>
</step>

<step id="check_and_publish">
Run ${tools.cli.check.name}: an example with a field the op doesn't take, or a value of the
wrong type, is an error. Then run ${tools.cli.generate.name} with the target `docs`; the
op's page shows each example as a `curl` call, a Heron call and the raw request,
with its response.
</step>
</howto>
