--
--  lab3_2.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Long_Long_Integer_Text_IO; use Ada.Long_Long_Integer_Text_IO;

procedure Lab3_2 is

   -- greater n overflow Long_Long_Integer;
   Max_N : constant := 66;

   function Coefficient (N : Integer; K_In : Integer) return Long_Long_Integer is
      K   : Integer := K_In;
      Row : array (0 .. Max_N) of Long_Long_Integer := (0 => 1, others => 0);
   begin
      if K < 0 or K > N then
         return 0;
      end if;
      if K > N - K then
         K := N - K;
      end if;

      for I in 1 .. N loop
         for J in reverse 1 .. Integer'Min (I, K) loop
            Row (J) := Row (J) + Row (J - 1);
         end loop;
      end loop;

      return Row (K);
   end Coefficient;

   N, K : Integer;

begin
   Put ("Wprowadź naturalne n: ");
   Get (N);
   if N < 0 or N > Max_N then
      Put_Line ("n jest za duże (lub ujemne)");
   else
      Put ("Wprowadź naturalne k: ");
      Get (K);
      Put ("Współczynnik Newtona to: ");
      Put (Coefficient (N, K), 0);
      New_Line;
   end if;
end Lab3_2;
