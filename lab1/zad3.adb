--
-- zad3.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Zad3 is
   N, P      : Integer;
   Copy_N    : Integer;
   Reverse_N : Long_Long_Integer := 0;
begin
   Put_Line ("Wpisz liczbę całkowitą");
   Get (N);
   Put_Line ("Wpisz podstawę");
   Get (P);

   Copy_N := N;

   if P < 2 then
      Put_Line ("Podstawa musi być min. 2");
      return;
   end if;

   -- negative n intentionally fails here
   while N > 0 loop
      Reverse_N := Reverse_N * Long_Long_Integer (P) + Long_Long_Integer (N mod P);
      N := N / P;
   end loop;

   Put ("Liczba ");
   Put (Copy_N, Width => 0);
   Put (" o podstawie ");
   Put (P, Width => 0);
   if Long_Long_Integer (Copy_N) = Reverse_N then
      Put_Line (" jest palindromem");
   else
      Put_Line (" nie jest palindromem");
   end if;
end Zad3;
