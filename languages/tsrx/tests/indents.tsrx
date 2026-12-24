type A = {
  b: string;
};

export function App({
  list,
}: Props) @{
  const a = b
    ? {
       ^ 6 eof
        c: 1,
      }
    : null;
  <div
    class="a"
    onClick={() => {
      go();
    }}
  >
    text
    @if (a) {
      <b />
    } @else {
      <i>
        {a}
      </i>
    }
    @for (const x of list; key x.id) {
      <li>{x}</li>
    } @empty {
      <p />
    }
    @switch (a) {
      @case 1: {
        <b />
      }
      @default: {
        <i />
      }
    }
    @try {
      <A
        b
      />
    } @pending {
      <B />
    } @catch (e) {
      <C />
    }
  </div>
  <style>
    .a {
      color: red;
    }
  </style>
}
