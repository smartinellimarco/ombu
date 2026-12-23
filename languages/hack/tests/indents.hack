use namespace HH\Lib\{
  C,
  Vec,
};

<<Attribute>>
enum Status: int {
  A = 1;
  B = 2;
}

type Row = shape(
  'id' => int,
  'name' => string,
);

<<Attribute>>
final class Order extends Model {
  use Loggable;

  /**
   * a
   */
  public async function genAll(
    int $first,
    string $name,
  ): Awaitable<vec<int>> {
    $rows = await self::genRows(
      $first,
      $name,
    );
    $ids = Vec\map($rows, $row ==> $row->id)
      |> Vec\filter($$, $id ==> $id > 0)
      |> Vec\sort($$);
    foreach ($rows as $row) {
      if ($row->isOpen()) {
        continue;
      } else if ($row->isNew()) {
        break;
      } else {
        $row->close();
      }
    }
    switch ($first) {
      case 1:
             ^ 8
      case 2:
        a();
        break;
      default:
        b();
    }
    $total = $a
      + $b;
    $lines = vec[
      1,
      dict[
        'a' => 1,
      ],
    ];
    $names = Vec\map($rows, $row ==> {
      return $row->name;
    });
    $query
      ->where(1)
      ->limit(
        2,
      );
    try {
      c();
    } catch (Exception $e) {
      d();
    } finally {
      e();
    }
    return
      <div
        class="card"
        id="a"
      >
        <ui:button />
        <p>
          {$this->name}
        </p>
      </div>;
  }
}
