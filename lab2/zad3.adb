--
-- zad3.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Zad3 is
   X          : Integer;
   Factor     : Integer := 2;
   Count      : Integer;
   First_Flag : Boolean := True;
begin
   Put_Line ("podaj liczbę do rozłożenia");
   Get (X);

   if X < 2 then
      if X = 1 then
         Put_Line ("1=1");
      else
         Put_Line ("Podaj liczbę >= 1");
      end if;
      return;
   end if;

   Put (X, Width => 0);
   Put ("=");

   while Factor <= X / Factor loop
      Count := 0;
      while X mod Factor = 0 loop
         X := X / Factor;
         Count := Count + 1;
      end loop;

      if Count > 0 then
         if not First_Flag then
            Put ("*");
         end if;
         Put (Factor, Width => 0);
         if Count > 1 then
            Put ("^");
            Put (Count, Width => 0);
         end if;
         First_Flag := False;
      end if;

      if Factor = 2 then
         Factor := 3;
      else
         Factor := Factor + 2;
      end if;
   end loop;

   if X > 1 then
      if not First_Flag then
         Put ("*");
      end if;
      Put (X, Width => 0);
   end if;
   New_Line;
end Zad3;
