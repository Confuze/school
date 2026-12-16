--
--  lab3_3.adb Jan Suchanek
--  

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Lab3_3 is

   function Nth_Prime (N : Integer) return Integer is
      Primes  : array (0 .. N - 1) of Integer := (others => 0);
      Count   : Integer := 0;
      I       : Integer := 2;
      J       : Integer;
      Divided : Boolean;
   begin
      while Count < N loop
         Divided := False;
         J := 0;
         while J < Count and then not Divided
           and then Primes (J) * Primes (J) <= I
         loop
            if I mod Primes (J) = 0 then
               Divided := True;
            end if;
            J := J + 1;
         end loop;

         if not Divided then
            Primes (Count) := I;
            Count := Count + 1;
         end if;

         I := I + 1;
      end loop;

      return Primes (Count - 1);
   end Nth_Prime;

   N : Integer;

begin
   Put ("Podaj liczbę naturalną n: ");
   Get (N);
   if N < 1 then
      Put_Line ("n musi być >= 1");
   else
      Put (N, 0);
      Put ("-ta liczba pierwsza to: ");
      Put (Nth_Prime (N), 0);
      New_Line;
   end if;
end Lab3_3;
