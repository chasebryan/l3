--  SPDX-License-Identifier: GPL-2.0-only

with Ada.Command_Line;
with Ada.Text_IO;

with L3;
with L3.Names;
with L3.State;

procedure L3_CLI is
   package CLI renames Ada.Command_Line;
   package IO renames Ada.Text_IO;

   Command_Failed : exception;

   procedure Usage is
   begin
      IO.Put_Line ("l3 " & L3.Version);
      IO.Put_Line ("usage:");
      IO.Put_Line ("  l3 version");
      IO.Put_Line ("  l3 create <system>");
      IO.Put_Line ("  l3 destroy <system>");
      IO.Put_Line ("  l3 list [system]");
      IO.Put_Line ("  l3 put <system> <object> --content <text>");
      IO.Put_Line ("  l3 get <system> <object>");
      IO.Put_Line ("  l3 exec <system> <command> [args...]");
      IO.Put_Line ("  l3 self-test");
   end Usage;

   procedure Fail (Message : String) is
   begin
      IO.Put_Line (IO.Standard_Error, "error: " & Message);
      CLI.Set_Exit_Status (CLI.Failure);
      raise Command_Failed;
   end Fail;

   function Name_Arg (Index : Positive) return L3.Names.Name is
   begin
      return L3.Names.Parse (CLI.Argument (Index));
   end Name_Arg;
begin
   if CLI.Argument_Count = 0 then
      Usage;
      return;
   end if;

   declare
      Command : constant String := CLI.Argument (1);
   begin
      if Command = "help" or else Command = "--help" or else Command = "-h" then
         Usage;

      elsif Command = "version" then
         IO.Put_Line (L3.Version);

      elsif Command = "create" then
         if CLI.Argument_Count /= 2 then
            Fail ("create requires exactly one system name");
         end if;
         L3.State.Create_System (Name_Arg (2));
         IO.Put_Line ("created " & CLI.Argument (2));

      elsif Command = "destroy" then
         if CLI.Argument_Count /= 2 then
            Fail ("destroy requires exactly one system name");
         end if;
         L3.State.Destroy_System (Name_Arg (2));
         IO.Put_Line ("destroyed " & CLI.Argument (2));

      elsif Command = "list" then
         if CLI.Argument_Count = 1 then
            L3.State.List_Systems;
         elsif CLI.Argument_Count = 2 then
            L3.State.List_Objects (Name_Arg (2));
         else
            Fail ("list accepts zero or one system name");
         end if;

      elsif Command = "put" then
         if CLI.Argument_Count /= 5 or else CLI.Argument (4) /= "--content" then
            Fail ("put requires: l3 put <system> <object> --content <text>");
         end if;
         L3.State.Put_Object (Name_Arg (2), Name_Arg (3), CLI.Argument (5));
         IO.Put_Line ("put " & CLI.Argument (3) & " in " & CLI.Argument (2));

      elsif Command = "get" then
         if CLI.Argument_Count /= 3 then
            Fail ("get requires exactly one system and one object");
         end if;
         L3.State.Print_Object (Name_Arg (2), Name_Arg (3));

      elsif Command = "exec" then
         Fail ("execution backend is intentionally disabled in this foundation");

      elsif Command = "self-test" then
         declare
            Sample : constant L3.Names.Name := L3.Names.Parse ("sample-1");
         begin
            if L3.Names.Image (Sample) /= "sample-1" then
               Fail ("name round-trip failed");
            end if;
         end;

         begin
            declare
               Bad : constant L3.Names.Name := L3.Names.Parse ("../bad");
            begin
               IO.Put_Line (L3.Names.Image (Bad));
               Fail ("invalid name accepted");
            end;
         exception
            when L3.Names.Invalid_Name =>
               null;
         end;

         IO.Put_Line ("self-test ok");

      else
         Fail ("unknown command: " & Command);
      end if;
   end;

exception
   when Command_Failed =>
      null;
   when L3.Names.Invalid_Name =>
      IO.Put_Line (IO.Standard_Error, "error: invalid name");
      CLI.Set_Exit_Status (CLI.Failure);
   when L3.State.Error =>
      IO.Put_Line (IO.Standard_Error, "error: state operation failed");
      CLI.Set_Exit_Status (CLI.Failure);
end L3_CLI;
