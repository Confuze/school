package body Totient is

   function Totient (N : Natural) return Natural is
      M      : Natural := N;
      Result : Natural := N;
      P      : Natural := 2;
   begin
      while P <= M / P loop
         if M mod P = 0 then
            Result := Result / P * (P - 1);
            while M mod P = 0 loop
               M := M / P;
            end loop;
         end if;
         if P = 2 then
            P := 3;
         else
            P := P + 2;
         end if;
      end loop;

      if M > 1 then
         Result := Result / M * (M - 1);
      end if;
      return Result;
   end Totient;

end Totient;
