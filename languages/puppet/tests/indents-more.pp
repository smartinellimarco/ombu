class a {
  file {
    'b':
      ensure => file,
      ;
    ['c', 'd']:
      mode => '0644',
  }

  $e = [
    'f',
  ].filter |$g| {
    $g
  }

  $h = $i ? {
    'j' => {
      'k' => 1,
    },
    default => {},
  }

  $l = @("END")
  text
  ${m}
  | END

  case $n {
    'o': {
      p($q, {
        'r' => 1,
      })
    }
    default: {
    }
  }
}
