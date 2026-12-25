function a(): void {
  if ($a &&
    $b)
    c();
  else if ($c)
    d();
  else
    e();

  for (;;)
    a();

  foreach ($a as $b)
    c();

  while ($a)
    b();

  do
    a();
  while ($b);
}
