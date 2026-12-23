let hit = ({hit, children}: DocSearch.hitComponent) => {
  let toTitle = str =>
    str->Js.String2.charAt(0)

  let description = switch hit.url
    ->Js.String2.split("/")
    ->Belt.List.fromArray {
  | list{"docs", doc, ...rest} =>
    let path = rest->Belt.List.toArray
    let info =
      path
      ->Js.Array2.slice(~start=0)
      ->Js.Array2.map(path =>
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
    open Webapi
    a->ClassList.remove("b", () => {
      setState(_ => Inactive)
    })
  | None => None
  }
  let c = try d() catch {
  | Js.Exn.Error(obj) => obj
  }

  <Next.Link href={hit.url} className="flex">
    <span className="text">
      {description->React.string}
    </span>
    children
  </Next.Link>
}
