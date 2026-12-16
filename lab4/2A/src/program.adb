with Ada.Command_Line;    use Ada.Command_Line;
with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Totient;

procedure Program is
   N : Natural;
begin
   for I in 1 .. Argument_Count loop
      N := Natural'Value (Argument (I));
      Put ("totient(");
      Put (N, Width => 0);
      Put (") = ");
      Put (Totient.Totient (N), Width => 0);
      New_Line;
   end loop;
end Program;
