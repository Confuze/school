--
--  lab3_1.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Lab3_1 is

   --  with higher numbers stack gets filled, program crashes
   Max_N : constant := 1_000_000;

   type Bool_Array is array (Natural range <>) of Boolean;

   procedure Compute_Sieve (S : in out Bool_Array; N : Integer) is
      J : Integer;
   begin
      for I in 2 .. N loop
         S (I) := True;
     end loop;
      for I in 2 .. N loop
         if S (I) then
            J := I + I;
            while J <= N loop
               S (J) := False;
               J := J + I;
            end loop;
         end if;
      end loop;
   end Compute_Sieve;

   function Count_Primes (S : Bool_Array; N : Integer) return Integer is
      C : Integer := 0;
   begin
      for I in 2 .. N loop
         if S (I) then
            C := C + 1;
         end if;
      end loop;
      return C;
   end Count_Primes;

   function Prime_Numbers (N : Integer) return Integer is
      Sieve : Bool_Array (0 .. N);
   begin
      Compute_Sieve (Sieve, N);
      return Count_Primes (Sieve, N);
   end Prime_Numbers;

   N : Integer;

begin
   Put ("Podaj liczbę naturalną n: ");

   N := Integer'Value (Get_Line);

   if N < 0 then
      Put_Line ("Błąd: podana liczba jest ujemna.");
   elsif N > Max_N then
      Put_Line ("Błąd: podana liczba jest za duża.");
   else
      Put ("Liczba liczb pierwszych nie większych niż ");
      Put (N, 0);
      Put (": ");
      Put (Prime_Numbers (N), 0);
      New_Line;
   end if;

exception
   when Constraint_Error | End_Error =>
      Put_Line ("Błąd: podana wartość nie jest liczbą całkowitą.");
end Lab3_1;
