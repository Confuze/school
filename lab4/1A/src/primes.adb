package body Primes is

   function Prime_Numbers (N : Natural) return Natural is
      Sieve : array (0 .. N) of Boolean := (others => True);
      Count : Natural := 0;
      I     : Natural := 2;
   begin
      while I <= N / I loop
         if Sieve (I) then
            for K in I .. N / I loop
               Sieve (I * K) := False;
            end loop;
         end if;
         I := I + 1;
      end loop;

      for K in 2 .. N loop
         if Sieve (K) then
            Count := Count + 1;
         end if;
      end loop;
      return Count;
   end Prime_Numbers;

   function Prime (N : Positive) return Positive is
      Found   : array (1 .. N) of Positive;
      Count   : Natural := 0;
      I       : Positive := 2;
      J       : Positive;
      Divided : Boolean;
   begin
      while Count < N loop
         Divided := False;
         J := 1;
         while J <= Count and then Found (J) <= I / Found (J) loop
            if I mod Found (J) = 0 then
               Divided := True;
               exit;
            end if;
            J := J + 1;
         end loop;

         if not Divided then
            Count := Count + 1;
            Found (Count) := I;
         end if;
         I := I + 1;
      end loop;
      return Found (N);
   end Prime;

   function Is_Prime (N : Natural) return Boolean is
      I : Natural := 3;
   begin
      if N < 2 then
         return False;
      end if;
      if N mod 2 = 0 then
         return N = 2;
      end if;
      while I <= N / I loop
         if N mod I = 0 then
            return False;
         end if;
         I := I + 2;
      end loop;
      return True;
   end Is_Prime;

end Primes;
