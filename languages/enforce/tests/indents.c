/**
 * A door
 */
class Door : House
{
//^ 4
	int m_A;
//          ^ 4

	void Open(int a,
		int b)
	{
//   ^ 8
		if (a)
//            ^ 12
			b = 1;
		else if (b)
//                 ^ 12
			b = 2;
		else
//          ^ 12
			b = 3;

		if (b) {
			b = 4;
		} else {
//              ^ 12
			b = 5;
		}
//       ^ 8

		foreach (int i : list)
			Print(
				i
			);

		#ifdef SERVER
		while (true)
		{
			b++;
		}
		#endif

		switch (a)
		{
//       ^ 12
			case 1:
//                 ^ 16
				b = 6;
//                    ^ 16
				break;
//                    ^ 12
			default:
//                  ^ 16
				return;
		}
	}
//   ^ 4
}
//^ 0
