MEMORY
{
  A (rx) : ORIGIN = 0, LENGTH = 1K
}

SECTIONS
{
  .b :
  {
    *(.b)
  } > A
}
