class A
feature
	b (c: D)
		do
			if c then
				g
--                                       ^ 16
			else
				h
--                                       ^ 16
			end
--                                       ^ 12
			from
				i := 1
			until
				i > 3
			loop
				g
--                                       ^ 16
			end
			inspect c
			when 1 then
				h
--                                       ^ 16
			else
				g
--                                       ^ 16
			end
--                                       ^ 12
		end
end
