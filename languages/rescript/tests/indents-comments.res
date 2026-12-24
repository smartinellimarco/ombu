let hit = ({hit, children}: DocSearch.hitComponent) => {
  // below
  let toTitle = str => // after
    str->Js.String2.charAt(0)

  let description = switch hit.url
    // below
    ->Js.String2.split("/")
    ->Belt.List.fromArray {
  | list{"docs", doc, ...rest} => // after
    let path = rest->Belt.List.toArray
    let info =
      // below
      path
      ->Js.Array2.slice(~start=0)
      ->Js.Array2.map(path => // after
        switch path {
        | "api" => "API"
        | other => toTitle(other)
        }
      )
    info
  | _ => ""
  }

  switch url {
  | Some(a) =>
    // below
    open Webapi
    a->ClassList.remove("b", () => { // after
      setState(_ => Inactive)
    })
  | None => None
  }
  let c = try d() catch {
  | Js.Exn.Error(obj) => obj
  }

  <Next.Link href={hit.url} className="flex">
    // below
    <span className="text"> // after
      {description->React.string}
    </span>
    children
  </Next.Link>
}
