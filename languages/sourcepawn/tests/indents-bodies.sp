void a(int b)
{
  if (b > 1)
    c();
  else if (b < 1)
    d();
  else
    e();
  while (b > 1)
    c();
  for (int d = 1; d < b; d++)
    c();
  do
    c();
  while (b > 1);
}
