# Client halves {#client_halves}

A plugin's client half runs in the Sparrow desktop app, beside Rookery's console. Rookery turns it into a web module, `rookery.p.<plugin>.client`, which the hub sends to people signed in.

Name the entry in `plugin.json` as `"entry": { "definition": "plugin.ts", "client": "client.ts" }`. When the plugin is installed, Rookery builds a TypeScript entry with Bun into one ES module.

## A client half {#a_client_half}

```ts title="client.ts"
import { defineClient } from "@rookery/sdk/client"

export default defineClient((rk) => {
  rk.signal.addEventListener("abort", () => console.info(`${rk.id} unloaded`))
})
```

`defineClient` takes a function that runs when the module loads. It gets `rk`: the plugin's id and a `signal` that is aborted when the console unloads the plugin. The module calls the plugin's facets and the platform's through the console's session, as the person signed in, so it sees only what they may see. `@rookery/sdk/client` exports the generated types of every interface for those calls.

## Where the module goes {#where_the_module_goes}

The module's files go into the hub's modules directory, `/var/lib/rookery/hub/modules`.

Rookery itself has no UI. The console is part of Crow, which draws it for every `rookery.console` facet it finds; plugins' client halves load inside it.
